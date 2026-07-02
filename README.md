# Task9
## A Transaction Log Backup: stores all changes made to the database (such as INSERT, UPDATE, and DELETE) since the last log backup. It is used to recover data up to a specific point in time and helps minimize data loss in case of a failure.

### Example:

BACKUP LOG BikeStores531

TO DISK = 'D:\Backups\BikeStores531_Log.bak';


## A SQL Server Job: is an automated task managed by SQL Server Agent. It can be scheduled to run at specific times or intervals, making it useful for tasks such as database backups, maintenance, and executing SQL scripts automatically.

### Example:

BACKUP DATABASE BikeStores531

TO DISK = 'D:\Backups\BikeStores531_Full.bak';
