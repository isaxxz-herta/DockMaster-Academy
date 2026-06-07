SELECT 
    fk.name AS ForeignKey,
    OBJECT_NAME(fk.parent_object_id) AS TableName
FROM sys.foreign_keys fk
ORDER BY TableName;