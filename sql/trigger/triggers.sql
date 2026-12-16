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