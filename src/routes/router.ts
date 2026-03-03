import { Router } from "express";
import router from "./login"
import { createJWT } from "../utils/jwt";
import { middleware } from "./jwtMiddleware";
import rotaQuartos from "./quarto";
import rotaReservas from "./reserva";
import rotaLogin from "./login";
import rotaTarefas from "./task";

const handlerRouter = Router();

// rotas publicas
handlerRouter.use("/api/login", rotaLogin);
handlerRouter.use("/api/quartosDisponiveis", rotaQuartos);
handlerRouter.use("/tarefas", rotaTarefas);
// rotas privadas
handlerRouter.use("/api/reserva", middleware, rotaReservas);



export default handlerRouter