
-- создание бэкапа для версии ${version.version}

call DWH.INSTAL_LOG_NOTICE('${version.version}','','${version.module}',0,'','','install_begin','',
        'Install begining','','Install begining',0,'install_begin','начало устаноки поставки',0,'DWH','DWHBACKUP');

call DWH.INSTAL_DROP_ARCHIVE('${version.version}','','${version.module}',0,'','','install_begin','',
        'начало установки поставки','','начало установки поставки',1,'drop archive',
        'удаляем архив для бекапов, если архив существует и был выполнен откат поставки по нему',0,'DWH','DWHBACKUP');

call DWH.INSTAL_CREATE_ARCHIVE('${version.version}','','${version.module}',0,'','','install_begin','',
        'начало установки поставки','','начало установки поставки',2,'create backup archive',
        'создаем архив для бекапов, по названию патча',0,'DWH','DWHBACKUP');

<#assign allBackupTables="GL_SYSMOD ${all_backup_tables}">

-- GL_SYSMOD всегда сохраняем
call DWH.INSTAL_BACKUPALL('${version.version}','','${version.module}',0,'','','install_begin','','начало установки поставки','',
        'начало установки поставки',3,'backup_all','бекапируем все',0,'DWH',
        'DWHBACKUP','${allBackupTables?trim!""}','${all_backup_procedures!""}','${all_backup_functions!""}','${all_backup_views!""}');

call DWH.INSTAL_BACKUP_ROLLBACK('${version.version}','','${version.module}',
    1,'','','create_table','GL_SYSMOD','','table','создание table',
    0,'backup','генерация скрипта для отката',0,'DWH','DWHBACKUP');

<#assign currentIndex=1>

<#list all_backup_objects as bo>

<#assign boName="${bo.objectName}">

<#assign currentIndex = currentIndex + 1>

<#if bo.table>
    <#assign boType="table">
<#elseif (bo.view)>
    <#assign boType="view">
<#elseif (bo.function)>
    <#assign boType="function">
<#elseif (bo.procedure)>
    <#assign boType="procedure">
<#else>
    <#assign boType="!!!UNKNOWN_${bo.objectType.name()}!!!">
</#if>

call DWH.INSTAL_BACKUP_ROLLBACK('${version.version}','','${version.module}',
    ${currentIndex},'','','create_${boType}','${boName}','','${boType}',
    'создание ${boType}',0,'backup','генерация скрипта для роллбака',0,'DWH','DWHBACKUP');

</#list>



