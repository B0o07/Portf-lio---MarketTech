const express = require('express');
const bodyParcer= require('body-parser');
const { v4: uuidv4 } = require('uuid');
const { appendFile } = require('fs');
const { transcode } = require('buffer');
const app = express();
const port = 3000;

app.use(bodyParcer.json());

const contas = {
    '12345':{saldo:10000},
    '76498':{saldo:500}
}

const transacoes = [];


app.post('/apitransferencia',(req, res) => {
    const {contaOrigen, contaDestino, valor}= req.body;

    if(!contaOrigen || !contaDestino || !valor === undefined){
        return res.status(400).json({mensagem:' Dados incompletos'})
    }
    if(!contas[contaOrigen] || !contas[contaDestino]){
        return res.status(400).json({mensagem:' Conta origem ou conta destino náo existe'})
    }
    if(valor <= 0){
        return res.status(400).json({mensagem:' O valor da transferencia deve ser maior que zero'})
    }
    if(contas[contaOrigen].saldo < valor){
        return res.status(400).json({mensagem:' Saldo insuficiente'})
    }

    const idTransacao = uuidv4();
    const novaTransacao = {
        id : idTransacao,
        contaOrigen,
        contaDestino,
        valor,
        data: new Date().toISOString(),
        status:'Concluida'
    }

    transacoes.push(novaTransacao);
    contas[contaOrigen].saldo -=valor;
    contas[contaDestino].saldo +=valor;

    return res.status(200).json({
        mensagem:'Transferencia realizada',
        idTransacao,
        novoSaldoOrigem: contas[contaOrigen].saldo,
        novoSaldoDestino: contas[contaDestino].saldo
    });
})

app.listen(port,()=>{
    console.log(`API rodando em http://localhost:${port}`);
})
