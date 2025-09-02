--===================== Script version ${version.version}, applyed to ${version.applyedTo} ==========================

SET SCHEMA ${version.schema};

SET PATH ${version.path};

INSERT INTO GL_SYSVLOG (VPNAME, MESSAGE)
    VALUES ('${version.version}', 'Starting installing ''${version.version}''');

