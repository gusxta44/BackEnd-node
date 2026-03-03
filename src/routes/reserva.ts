import { Router } from "express";
import reservasController from "../controllers/reservasController";

const rotaReservas = Router();

rotaReservas.post("/", reservasController.criarPedido)

export default rotaReservas;