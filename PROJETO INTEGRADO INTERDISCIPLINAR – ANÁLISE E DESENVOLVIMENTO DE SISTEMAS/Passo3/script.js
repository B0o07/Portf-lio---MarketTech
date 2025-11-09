document.addEventListener('DOMContentLoaded', ()=>{

    const dadosExtrato = {
        saldo: 6899.90,
        transacoes:[
            { tipo:'venda', descricao:'Venda - Computador', valor:3468.90},
            { tipo: 'venda', descricao: 'Venda - Notebook Gamer TechMarket', valor: 6589.00 },
            { tipo: 'pix', descricao: 'Recebimento via Pix - Cliente Maria Silva (TechMarket)', valor: 2499.90 },
            { tipo: 'cashback', descricao: 'Cashback concedido - Promoção TechMarket Prime', valor: 75.50 },
            { tipo: 'compra', descricao: 'Compra de componentes - Fornecedor TechParts', valor: -3240.80 },
            { tipo: 'taxa', descricao: 'Taxa de serviço da plataforma TechMarket Cloud', valor: -49.90 },
            { tipo: 'reembolso', descricao: 'Reembolso - Pedido cancelado no TechMarket', valor: -389.00 },
            { tipo: 'serviço', descricao: 'Serviço de manutenção remota - Cliente TechMarket Solutions', valor: -450.00 },
            { tipo: 'pix', descricao: 'Pagamento Pix - Parceiro Logístico FastDelivery', valor: 980.25 },
            { tipo: 'taxa', descricao: 'Taxa de processamento de pagamento - TechMarket Pay', valor: -15.90 }
        ]
    };

    const saldoElemento = document.getElementById('saldo-conta');
    const listaTransacoesElemento = document.getElementById('lista-transacoes');

    saldoElemento.textContent = `Saldo ${dadosExtrato.saldo.toLocaleString('pt-BR',{
        style:'currency',
        currency:'BRL'
    })}`

    dadosExtrato.transacoes.forEach(transacao=>{
        const itemLista = document.createElement('li');
        itemLista.classList.add('transacao');

        if (Math.abs(transacao.valor) >= 5000) {
            itemLista.classList.add('destaque');
        }

    const valorFormatado = new Intl.NumberFormat('pt-BR',{
        style:'currency',
        currency:'BRL'
    }).format(transacao.valor);

    itemLista.innerHTML = `
    
    <div class="transacao-info">
    <span> ${transacao.descricao}</span>
    <small>${transacao.valor}</small>
    <span class="transacao-valor ${transacao.valor > 0 ? 'negativo' : ''}" >
    ${valorFormatado}
    `;
    listaTransacoesElemento.appendChild(itemLista);

    })

});
