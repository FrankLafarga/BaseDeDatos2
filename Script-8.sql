CREATE TABLE pagos (
    id_pago SERIAL PRIMARY KEY,
    id_estudiante INT NOT NULL,
    id_periodo INT NOT NULL,
    concepto VARCHAR(100) NOT NULL,
    monto DECIMAL(12,2) NOT NULL,
    fecha_pago TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    metodo_pago VARCHAR(30),
    referencia VARCHAR(100),
    estado VARCHAR(20) DEFAULT 'PAGADO',

    CONSTRAINT fk_pago_estudiante
        FOREIGN KEY (id_estudiante)
        REFERENCES estudiantes(id_estudiante),

    CONSTRAINT fk_pago_periodo
        FOREIGN KEY (id_periodo)
        REFERENCES periodos_academicos(id_periodo),

    CONSTRAINT chk_monto
        CHECK (monto > 0)
);


INSERT INTO pagos
(id_estudiante, id_periodo, concepto, monto, metodo_pago, referencia)
values
(3, 2, 'Inscripción', 30000, 'Efectivo', 'REF003');

(1, 2, 'Inscripción', 3500.00, 'Tarjeta', 'REF001'),
(2, 2, 'Inscripción', 3500.00, 'Transferencia', 'REF002'),
(3, 2, 'Inscripción', 3500.00, 'Efectivo', 'REF003');

CREATE OR REPLACE FUNCTION validar_monto_maximo()
RETURNS TRIGGER
AS $$
BEGIN
    IF NEW.monto > 20000 THEN
        RAISE EXCEPTION 'El monto supera el límite permitido.';
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER trg_validar_monto_maximo
BEFORE INSERT
ON pagos
FOR EACH ROW
EXECUTE FUNCTION validar_monto_maximo();
