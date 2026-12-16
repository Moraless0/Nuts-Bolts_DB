CREATE OR REPLACE FUNCTION fn_revisar_dpi()
RETURNS TRIGGER
AS $$
BEGIN

    IF NEW.dpi IS NULL OR LENGTH(NEW.dpi) <> 13 THEN
        RAISE EXCEPTION 'El dpi (%) debe tener 13 digitos', NEW.dpi
            USING ERRCODE = 'check_violation',
                HINT = 'Ingresa dpi con 13 digitos';
    END IF;

    RETURN NEW;
END ;
$$ LANGUAGE plpgsql;

CREATE TRIGGER tgr_verificar_dpi
BEFORE INSERT OR UPDATE ON usuario
FOR EACH ROW
EXECUTE FUNCTION fn_revisar_dpi();

CREATE OR REPLACE FUNCTION fn_revisar_usuario_vehiculo()
RETURNS TRIGGER
AS $$
DECLARE
    v_rol usuario.rol%TYPE;
BEGIN

    SELECT U.rol INTO v_rol
    FROM usuario U
    WHERE NEW.dueno_id =  U.id;

    IF v_rol <> 'Cliente' OR v_rol IS NULL THEN
        RAISE EXCEPTION 'EL vehiculo debe ser de una persona con el rol de Usuario'
            USING ERRCODE = 'check_violation',
                HINT = 'Solo se permite el ingreso de vehiculos de clientes';
    END IF;
    RETURN NEW;

END ;
$$ LANGUAGE plpgsql;

CREATE TRIGGER tgr_validar_usuario
BEFORE INSERT OR UPDATE ON vehiculo
FOR EACH ROW
EXECUTE FUNCTION fn_revisar_usuario_vehiculo();