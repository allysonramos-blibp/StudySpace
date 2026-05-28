document.addEventListener('DOMContentLoaded', () => {
    inicializarMenu();
    carregarPaginaInicial();
    inicializarModal();
    configurarFormularioContato();
    inicializarSlider();
    inicializarFaqAccordion();
    configurarFiltrosCategoria();
});

function inicializarMenu() {
    const links = document.querySelectorAll('.nav-link');
    const paginas = document.querySelectorAll('.pagina-view');

    links.forEach(link => {
        link.addEventListener('click', (e) => {
            e.preventDefault();
            
            links.forEach(l => l.classList.remove('active'));
            paginas.forEach(p => p.classList.remove('active'));

            link.classList.add('active');
            const targetId = link.getAttribute('data-target');
            document.getElementById(targetId).classList.add('active');
            
            if (targetId === 'view-inicio') {
                carregarPaginaInicial();
            } else if (targetId === 'view-quem-somos') {
                carregarEquipe();
            } else if (targetId === 'view-materiais') {
                carregarMateriais('todos'); 
            
            }
            
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    });
}

async function carregarPaginaInicial() {
    try {
        const response = await fetch('/api/inicial');
        const dados = await response.json();
        
        const introInicial = document.getElementById('intro-inicial');
        if (introInicial && dados) {
            introInicial.innerHTML = `
                <h2>${dados.titulo}</h2>
                <p>${dados.descricao}</p>
                
                <h3>${dados.subtitulo_recursos}</h3>
                <p><strong>Organização de tarefas:</strong> ${dados.txt_tarefas}</p>
                <p><strong>Acompanhamento de progresso:</strong> ${dados.txt_progresso}</p>
                <p><strong>Conteúdo educacional:</strong> ${dados.txt_blog}</p>

                <h3>${dados.titulo_dicas}</h3>
                <p>${dados.txt_dicas}</p>
            `;
        }
    } catch (error) {
        console.error(error);
    }
}

async function carregarMateriais(categoria = 'todos') {
    try {
        const url = categoria === 'todos' ? '/api/posts' : `/api/posts?categoria=${categoria}`;
        const response = await fetch(url); 
        const posts = await response.json();
        
        const gridBlog = document.getElementById('lista-posts');
        if (!gridBlog) return;
        
        gridBlog.innerHTML = ''; 
        
        if(posts.length === 0) {
            gridBlog.innerHTML = '<p style="grid-column: 1/-1; text-align: center; color: #64748b; padding: 40px 0;">Nenhum artigo encontrado para esta categoria.</p>';
            return;
        }
        
        posts.forEach(post => {
            const card = document.createElement('div');
            card.className = 'blog-card';
            
            const imagemPadrao = 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=600';
            const urlImagem = post.imagem_url ? post.imagem_url.trim() : imagemPadrao;
            
            card.innerHTML = `
                <div class="blog-card-img-wrapper">
                    <img src="${urlImagem}" alt="${post.titulo}" onerror="this.onerror=null; this.src='${imagemPadrao}';">
                </div>
                <div class="content">
                    <h3>${post.titulo}</h3>
                    <p>${post.conteudo.substring(0, 95)}...</p> 
                    <a href="#" class="view-post-btn">View Post &rarr;</a>
                </div>
            `;
            
            const btnView = card.querySelector('.view-post-btn');
            btnView.addEventListener('click', (e) => {
                e.preventDefault();
                abrirPostCompleto(post);
            });

            gridBlog.appendChild(card);
        });
    } catch (error) {
        console.error(error);
    }
}

function configurarFiltrosCategoria() {
    const botoes = document.querySelectorAll('.filter-btn');
    botoes.forEach(botao => {
        botao.addEventListener('click', function() {
            botoes.forEach(b => b.classList.remove('active'));
            this.classList.add('active');
            
            const categoriaEscolhida = this.getAttribute('data-category');
            carregarMateriais(categoriaEscolhida);
        });
    });
}

async function carregarEquipe() {
    try {
        const response = await fetch('/api/equipe');
        const membros = await response.json();
        
        const containerEquipe = document.getElementById('lista-equipe');
        if (!containerEquipe) return;
        
        containerEquipe.innerHTML = ''; 
        
        membros.forEach(membro => {
            const card = document.createElement('div');
            card.className = 'profile-card';
            
            card.innerHTML = `
                <img src="${membro.imagem_url}" alt="${membro.nome}">
                <div class="profile-text">
                    <h3>${membro.nome}</h3>
                    <p>${membro.descricao}</p>
                </div>
            `;
            containerEquipe.appendChild(card);
        });
    } catch (error) {
        console.error(error);
    }
}

function abrirPostCompleto(post) {
    const modal = document.getElementById('post-modal');
    
    document.getElementById('modal-imagem').src = post.imagem_url || 'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=600';
    document.getElementById('modal-titulo').innerText = post.titulo;
    document.getElementById('modal-conteudo').innerText = post.conteudo;
    
    modal.style.display = 'block';
    document.body.style.overflow = 'hidden'; 
}

function inicializarModal() {
    const modal = document.getElementById('post-modal');
    const btnFechar = document.querySelector('.close-modal');

    if (!modal || !btnFechar) return;

    btnFechar.addEventListener('click', () => {
        modal.style.display = 'none';
        document.body.style.overflow = 'auto'; 
    });

    window.addEventListener('click', (e) => {
        if (e.target === modal) {
            modal.style.display = 'none';
            document.body.style.overflow = 'auto';
        }
    });
}

function configurarFormularioContato() {
    const form = document.getElementById('form-contato');
    if (!form) return;

    form.addEventListener('submit', (e) => {
        e.preventDefault();
        const nome = document.getElementById('nome').value;
        alert(`Obrigado pelo contato, ${nome}! Sua mensagem foi simulada com sucesso e enviada ao e-mail dos desenvolvedores.`);
        form.reset();
    });
}

function inicializarSlider() {
    const slides = $('.slide');
    let indiceAtual = 0;

    function mostrarSlide(index) {
        slides.removeClass('active');
        slides.eq(index).addClass('active');
    }

    $('.next-btn').click(() => {
        indiceAtual = (indiceAtual + 1) % slides.length;
        mostrarSlide(indiceAtual);
    });

    $('.prev-btn').click(() => {
        indiceAtual = (indiceAtual - 1 + slides.length) % slides.length;
        mostrarSlide(indiceAtual);
    });

    setInterval(() => {
        indiceAtual = (indiceAtual + 1) % slides.length;
        mostrarSlide(indiceAtual);
    }, 6000);
}

function inicializarFaqAccordion() {
    $('.faq-pergunta').click(function() {
        const itemPai = $(this).parent('.faq-item');
        
        if (itemPai.hasClass('active')) {
            itemPai.removeClass('active');
        } else {
            $('.faq-item').removeClass('active');
            itemPai.addClass('active');
        }
    });
}