
INSERT INTO GL_SYSVLOG (ID_LOG, VPNAME, MESSAGE)
    VALUES (SEQ_GL_SYSVLOG.NEXTVAL, '${version.version}', 'Trunk ''${version.version}'' is successfully installed');

COMMIT;

<#include "check_errors.ftl">

<#include "start_jobs.ftl">

SPOOL OFF

DISCONNECT