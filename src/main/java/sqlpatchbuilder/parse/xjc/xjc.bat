set JAVA_HOME="C:\JDK\jdk1.8.0_131"

set path=%JAVA_HOME%\bin;%PATH%

rem xjc.exe -p ru.rbt.sqlmodule.parse.xjc -d C:\develop\projects\BarsGL\BarsGL_Online_SQL\barsgl-sql\barsgl-sql-module\src\main\java -xmlschema C:\develop\projects\BarsGL\BarsGL_Online_SQL\barsgl-sql\barsgl-sql-module\src\main\java\ru\rbt\sqlmodule\parse\xjc\trunk.xsd
xjc.exe -p ru.rbt.sqlmodule.parse.xjc -d C:\develop\projects\BarsGL\BarsGL_Online_SQL\barsgl-sql\barsgl-sql-module\src\main\java -xmlschema C:\develop\projects\BarsGL\BarsGL_Online_SQL\barsgl-sql\barsgl-sql-module\src\main\java\ru\rbt\sqlmodule\parse\xjc\versions.xsd
rem C:\dev\tools\jdk8\bin\xjc.exe -p ru.rbt.sqlmodule.parse.xjc.table -d C:\dev\projects\barsgl-sql\barsgl-sql-module\src\main\java -xmlschema C:\dev\projects\barsgl-sql\barsgl-sql-module\src\main\java\ru\rbt\sqlmodule\parse\xjc\table-definition.xsd