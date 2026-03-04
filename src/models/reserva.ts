export type Reserva = {
    pedido_id: number;
    quarto_id: number;
    adicional_id: number;
    data_fim: string;
    data_inicio: string;
}

export type pedido =  {
    usuario_id: number;
    cliente_id: number;
    pagamento: string;
}