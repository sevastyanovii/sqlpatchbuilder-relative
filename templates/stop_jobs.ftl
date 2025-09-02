-- добавляем поле GL_INSTALL_JOB.CHK

BEGIN
    DB_CONF.ADD_COLUMN_IF_ABSENT(USER, 'GL_INSTALL_JOB', 'CHK', q'[VARCHAR2(64)]');
END;
/

begin
    DB_CONF.ADD_CONSTRAINT_IF_ABSENT(USER, 'GL_INSTALL_JOB', 'CH_INSTJOB01', q'[CHECK (CHK in ('SAVED','RESTORED'))]');
end;
/

update GL_INSTALL_JOB set CHK = 'RESTORED' where CHK is null;

COMMIT;

DECLARE
  L_ALREADY_NOTNULL EXCEPTION;
  PRAGMA EXCEPTION_INIT(L_ALREADY_NOTNULL, -01442);
BEGIN
  EXECUTE IMMEDIATE 'ALTER TABLE GL_INSTALL_JOB MODIFY CHK NOT NULL';
EXCEPTION
  WHEN L_ALREADY_NOTNULL THEN NULL;
END;
/

-- остановка запущенных задач с сохранением состояния
declare
    e_notstarted exception;
    pragma exception_init(e_notstarted, -27366);

    procedure clean_sched is
        pragma autonomous_transaction;
    begin
        delete from gl_install_job where chk = 'RESTORED';
        commit;
    end clean_sched;

    procedure create_sched(a_job_name varchar2, a_state varchar2) is
        pragma autonomous_transaction;
    begin
        begin
            insert into gl_install_job (job_name, state,chk) values (a_job_name, a_state, 'SAVED');
        exception
            when dup_val_on_index then
                update gl_install_job t set ts = systimestamp where t.job_name = a_job_name;
                dbms_output.put_line('Saved job '||a_job_name||' is found. Timestamp is updated now');
        end;
        commit;
    end create_sched;

begin
    clean_sched();
    for nn in (select * from user_scheduler_jobs where ENABLED = 'TRUE') loop
        create_sched(nn.job_name, nn.state);
        dbms_scheduler.disable(nn.job_name, true);
        dbms_output.put_line('Disabled job: '||nn.job_name);
        begin
            dbms_scheduler.stop_job(nn.job_name, true);
            dbms_output.put_line('Stopped job with force option: '||nn.job_name);
        exception
            when e_notstarted then null;
        end;
    end loop;
end;
/
