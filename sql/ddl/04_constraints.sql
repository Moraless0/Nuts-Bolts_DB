ALTER TABLE vehiculo
    ADD CONSTAINT fk_usuario
        FOREIGN KEY (usuario_id) REFERENCES usuario(id)
        ON DELETE CASCADE;