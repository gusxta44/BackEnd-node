import { Router } from "express";
import loginController from "../controllers/loginController";
import { Request, Response, NextFunction } from "express";

const rotaLogin = Router();

rotaLogin.post("/", loginController.loginCliente);
rotaLogin.post("/cadastro", loginController.cadastroCliente);

export default rotaLogin;