//Para crear los login para tener acceso en el motor de basse de datos,realizarlo en la db con nombre master



sp_addlogin andres,admindos, null, null, "Andres Alba"
go
sp_addlogin michell,admindos, null, null, "Michell Yang"
go
sp_addlogin ansony,adminuno, null, null, "Ansony B. Romero"
go
sp_addlogin joel,admintres, null, null, "Carlos Bermudez"



//Agregar usuarios a cada login  creado para el motor

go
sp_adduser joel
go
sp_adduser ansony
go
sp_adduser andres
go
sp_adduser michell
-----------------------------------------------------------------------------------------

//Para crear los grupos 

go
sp_addgroup ADMIN2
go
sp_addgroup ADMIN1
go
sp_addgroup ADMIN3

 go
sp_changegroup "ADMIN2", michell
go
sp_changegroup "ADMIN2", andres
go
sp_changegroup "ADMIN1", ansony
go
sp_changegroup "ADMIN3", joel





//PERMISOS DE LOS GRUPOS ADMIN1,ADMIN2,ADMIN3

//ADMIN2:
//_____________________________________________________________________________________________________________________________-
//Tablas: 
//SELECT,UPDATE,DELETE,INSERT,CREATE en TODAS LAS TABLAS
//Triggers:
//Todos
//Procedure:
//Todos
//Asignar privilegios




go
GRANT CREATE TABLE TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE on CLIENTE TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE on USUARIO TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE on CUENTA TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE on TARJETAS TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE on CLIENTE TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE ON TRANS_CUENTAS TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE ON TRANS_TARJETAS TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE ON TRANSFERENCIAS TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE ON RESPALDO_CLAVES TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE ON RESPALDO_TARJETAS TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE ON RESPALDO_TRANS_TARJETAS TO ADMIN2
go
GRANT SELECT,INSERT,UPDATE,DELETE ON RES_TRANS_CUENTAS TO ADMIN2
go
GRANT EXECUTE ON ins_TRANS_CUENTAS TO ADMIN2
go
GRANT EXECUTE ON validarLOGIN TO ADMIN2
go
GRANT EXECUTE ON validarREGISTRO TO ADMIN2
go
GRANT EXECUTE ON reactivarCUENTA TO ADMIN2
go
GRANT EXECUTE ON consultaCUENTAS TO ADMIN2
go
GRANT EXECUTE ON consultaTARJETA TO ADMIN2
go
GRANT EXECUTE ON validarPAGOTARJETA TO ADMIN2
go
GRANT EXECUTE ON ins_TRANS_TARJETAS TO ADMIN2
go
GRANT EXECUTE ON TRANSFERENCIA TO ADMIN2
go
GRANT EXECUTE ON validarLOGOUT TO ADMIN2






//ADMIN1:
//________________________________________________________________________________________________________________________________

//Tablas: SELECT,INSERT,UPDATE,DELETE  en TRANS_TARJETAS,TRANS_CUENTAS,TARJETAS,CLIENTE,USUARIO,CUENTA

//Procedure:ins_TRANS_CUENTAS,validarLOGIN,validarREGISTRO ,consultaCUENTAS,consultaCUENTAS,validarPAGOTARJETA,TRANSFERENCIA,validarLOGOUT 


//6 tablas,4 validaciones, 2 transferencias y 2 consultas



//Triggers:


go
GRANT SELECT,INSERT,UPDATE,DELETE on CLIENTE TO ADMIN1
go
GRANT SELECT,INSERT,UPDATE,DELETE on USUARIO TO ADMIN1
go
GRANT SELECT,INSERT,UPDATE,DELETE on CUENTA TO ADMIN1
go
GRANT SELECT,INSERT,UPDATE,DELETE on TARJETAS TO ADMIN1
go
GRANT SELECT,INSERT,UPDATE,DELETE on TRANS_CUENTAS TO ADMIN1
go
GRANT SELECT,INSERT,UPDATE,DELETE on TRANS_TARJETAS TO ADMIN1
go
GRANT SELECT,INSERT,UPDATE,DELETE ON TRANSFERENCIAS TO ADMIN2
go
GRANT EXECUTE ON ins_TRANS_CUENTAS TO ADMIN1 
go
GRANT EXECUTE ON validarLOGIN TO ADMIN1
go
GRANT EXECUTE ON validarREGISTRO TO ADMIN1
go
GRANT EXECUTE ON consultaCUENTAS TO ADMIN1
go
GRANT EXECUTE ON consultaTARJETA TO ADMIN1
go
GRANT EXECUTE ON TRANSFERENCIA TO ADMIN2


//ADMIN3:
//___________________________________________________________________________________________

//Tablas: SELECT,INSERT,UPDATE,DELETE  en TARJETAS,CLIENTE,USUARIO,CUENTA,

//Procedure:validarLOGOUT ,validarLOGIN,validarREGISTRO ,consultaCUENTAS,consultaTARJETA

//3 validaciones,4 tablas y 2 consultas

//Triggers:


go
GRANT SELECT,INSERT,UPDATE,DELETE on CLIENTE TO ADMIN3
go
GRANT SELECT,INSERT,UPDATE,DELETE on USUARIO TO ADMIN3
go
GRANT SELECT,INSERT,UPDATE,DELETE on CUENTA TO ADMIN3
go
GRANT SELECT,INSERT,UPDATE,DELETE on TARJETAS TO ADMIN3

go
GRANT EXECUTE ON validarLOGIN TO ADMIN3
go
GRANT EXECUTE ON validarREGISTRO TO ADMIN3
go
GRANT EXECUTE ON consultaCUENTAS TO ADMIN3
go
GRANT EXECUTE ON consultaTARJETA TO ADMIN3
go
GRANT EXECUTE ON validarLOGOUT  TO ADMIN3

//consultar ususarios
go
sp_helpuser


