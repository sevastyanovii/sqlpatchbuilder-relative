<#if (table.columns[0].defaultValue)??>
    <#assign defaultExpr=" DEFAULT ${table.columns[0].defaultValue}">
<#else>
    <#assign defaultExpr="">
</#if>

<#if table.columns[0].mandatory>
    <#assign notNull=" NOT NULL">
<#else>
    <#assign notNull="">
</#if>

CALL CREATE_TABLE_IF_ABSENT(
    '${version.schema}'
    , '${table.name}'
    , '${table.columns[0].name} ${table.columns[0].type} ${defaultExpr}${notNull}'
    , ''
);

COMMIT;

CALL DWH.CHGAUT2 ('${version.schema}', '${table.name}', 'FILE', 'DWHDATA');

COMMIT;

LABEL ON TABLE ${table.name}
	IS '${table.comments!""}';

<#assign primaryKeys="">


COMMIT;

<#list table.columns as column>

-- === Adding table column ${table.name}.${column.name} ===

<#if (column.defaultValue)??>
    <#assign defaultExpr=" DEFAULT ${column.defaultValue}">
<#else>
    <#assign defaultExpr="">
</#if>

COMMIT;

CALL ADD_COLUMN_IF_ABSENT('${version.schema}', '${table.name}', '${column.name}', '${column.type} ${defaultExpr}');

<#if (column.mandatory)>
COMMIT;

CALL ADD_CONSTRAINT_IF_ABSENT('${version.schema}', '${table.name}', 'NN01_${table.name}_${column.name}', 'CHECK (${column.name} IS NOT NULL) ');
</#if>


LABEL ON COLUMN ${table.name} (${column.name} IS '${column.comments!""}');

<#if column.primary>
    <#assign primaryKeys=primaryKeys + column.name + ",">
</#if>

<#if (column.refTabColumn)??>

COMMIT;

CALL ADD_CONSTRAINT_IF_ABSENT('${version.schema}', '${table.name}', 'FK01_${table.name}_${column.name}',
    'FOREIGN KEY (${column.name}) REFERENCES ${column.refTabColumn.foreignTableName} (${column.refTabColumn.foreignTabColumnName})');
</#if>

</#list>

<#assign primaryKeys=primaryKeys?remove_ending(",")>

<#if primaryKeys?has_content>
COMMIT;

CALL ADD_CONSTRAINT_IF_ABSENT('${version.schema}', '${table.name}', 'PK01_${table.name}', 'PRIMARY KEY (${primaryKeys})');
</#if>

<#list table.constraints as constraint>
COMMIT;

CALL ADD_CONSTRAINT_IF_ABSENT('${version.schema}', '${table.name}', '${constraint.constraintName}', '${constraint.sqlExpression}');

</#list>

<#list table.indexes as index>

<#if index.unique>
    <#assign uniqueChar="1">
<#else>
    <#assign uniqueChar="0">
</#if>

COMMIT;

CALL CREATE_INDEX_IF_ABSENT('${version.schema}', '${index.indexName}', '${index.sqlExpression}', '${uniqueChar}');
CALL DWH.CHGAUT2 ('${version.schema}', '${index.indexName}', 'INDEX', 'DWHDATA');

</#list>

<#if table.tableData.rows?has_content>
-- Filling data of table ${table.name}. Number of rows: ${table.tableData.rows?size}
<#else>
-- No rows for filling
</#if>

<#list table.tableData.rows as data>
CALL GL_SYS_CU_REF('${table.name}', '${data.whereClass}', '${data.insertSql}', '${data.updateSql}');
</#list>

