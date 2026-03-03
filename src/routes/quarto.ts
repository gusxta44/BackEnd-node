import { Router } from "express";
import quartoController from "../controllers/quartoController";

const rotaQuartos = Router();

rotaQuartos.post("/", quartoController.disponiveis)

export default rotaQuartos;