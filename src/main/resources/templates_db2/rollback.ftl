SET SCHEMA ${version.schema};

SET PATH ${version.path};

INSERT INTO GL_SYSVLOG (VPNAME, MESSAGE)
    VALUES ('${version.version}', 'Начинаем откат версии ${version.version}');

call DWH.INSTAL_ROLLBACK_EXECUTE('${version.version}');

INSERT INTO GL_SYSVLOG (VPNAME, MESSAGE)
    VALUES ('${version.version}', 'Откат версии ${version.version} выполнен успешно');

COMMIT;