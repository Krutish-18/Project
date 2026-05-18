:root {
    --primary: #111827;
    --secondary: #1f2937;
    --accent: #06b6d4;
    --accent2: #8b5cf6;
    --light: #f9fafb;
    --dark: #0f172a;
    --gray: #6b7280;
    --success: #10b981;
    --glass: rgba(255,255,255,0.12);
    --border: rgba(255,255,255,0.2);
}

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Inter',sans-serif;
    background:linear-gradient(to bottom,#f8fafc,#eef2ff);
    color:var(--dark);
    overflow-x:hidden;
}

h1,h2,h3,h4{
    font-family:'Poppins',sans-serif;
}

.container{
    width:100%;
    max-width:1400px;
    margin:auto;
    padding:0 20px;
}

/* HEADER */

header{
    position:sticky;
    top:0;
    z-index:1000;
    backdrop-filter:blur(20px);
    background:rgba(255,255,255,0.75);
    border-bottom:1px solid rgba(255,255,255,0.3);
}

.header-container{
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:18px 0;
}

.logo{
    font-size:32px;
    font-weight:700;
    text-decoration:none;
    color:var(--primary);
}

.logo span{
    background:linear-gradient(45deg,var(--accent),var(--accent2));
    -webkit-background-clip:text;
    -webkit-text-fill-color:transparent;
}

nav ul{
    display:flex;
    list-style:none;
    gap:25px;
}

nav a{
    text-decoration:none;
    color:var(--dark);
    font-weight:500;
    transition:0.3s;
    position:relative;
}

nav a::after{
    content:'';
    position:absolute;
    left:0;
    bottom:-6px;
    width:0%;
    height:2px;
    background:linear-gradient(90deg,var(--accent),var(--accent2));
    transition:0.3s;
}

nav a:hover::after{
    width:100%;
}

.search-bar{
    background:white;
    border-radius:50px;
    padding:10px 18px;
    display:flex;
    align-items:center;
    width:280px;
    box-shadow:0 8px 25px rgba(0,0,0,0.08);
}

.search-bar input{
    border:none;
    outline:none;
    width:100%;
    background:none;
}

/* HERO */

.hero{
    height:90vh;
    display:flex;
    align-items:center;
    justify-content:center;
    text-align:center;
    position:relative;
    overflow:hidden;
    background:
    linear-gradient(rgba(15,23,42,0.7),rgba(15,23,42,0.7)),
    url('https://images.unsplash.com/photo-1523275335684-37898b6baf30?q=80&w=1600&auto=format&fit=crop');
    background-size:cover;
    background-position:center;
}

.hero-content{
    color:white;
    max-width:850px;
    z-index:2;
}

.hero h1{
    font-size:70px;
    line-height:1.1;
    margin-bottom:25px;
    animation:fadeUp 1s ease;
}

.hero p{
    font-size:20px;
    opacity:0.9;
    margin-bottom:40px;
}

.btn{
    padding:14px 34px;
    border-radius:50px;
    text-decoration:none;
    font-weight:600;
    transition:0.4s;
    display:inline-block;
}

.btn-primary{
    background:linear-gradient(45deg,var(--accent),var(--accent2));
    color:white;
    box-shadow:0 10px 30px rgba(139,92,246,0.35);
}

.btn-primary:hover{
    transform:translateY(-5px) scale(1.03);
}

.btn-secondary{
    border:1px solid rgba(255,255,255,0.4);
    color:white;
    backdrop-filter:blur(10px);
}

/* SECTION TITLES */

.section-title{
    text-align:center;
    margin:90px 0 50px;
}

.section-title h2{
    font-size:42px;
    margin-bottom:15px;
    color:var(--primary);
}

.section-title p{
    color:var(--gray);
    font-size:18px;
}

/* CATEGORY */

.categories{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(200px,1fr));
    gap:30px;
}

.category-card{
    background:rgba(255,255,255,0.7);
    backdrop-filter:blur(18px);
    border:1px solid rgba(255,255,255,0.3);
    border-radius:24px;
    padding:35px 20px;
    text-align:center;
    transition:0.4s;
    box-shadow:0 10px 30px rgba(0,0,0,0.05);
}

.category-card:hover{
    transform:translateY(-12px);
    background:white;
    box-shadow:0 20px 50px rgba(0,0,0,0.12);
}

.category-icon{
    width:80px;
    height:80px;
    margin:auto;
    margin-bottom:20px;
    border-radius:20px;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:34px;
    background:linear-gradient(45deg,var(--accent),var(--accent2));
    color:white;
}

/* PRODUCTS */

.products{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
    gap:30px;
}

.product-card{
    background:white;
    border-radius:25px;
    overflow:hidden;
    transition:0.4s;
    position:relative;
    box-shadow:0 15px 35px rgba(0,0,0,0.08);
}

.product-card:hover{
    transform:translateY(-10px);
}

.product-img{
    width:100%;
    height:260px;
    object-fit:cover;
    transition:0.5s;
}

.product-card:hover .product-img{
    transform:scale(1.08);
}

.product-info{
    padding:22px;
}

.product-info h3{
    margin-bottom:10px;
    font-size:20px;
}

.price{
    font-size:22px;
    font-weight:700;
    margin:15px 0;
    color:var(--primary);
}

.old-price{
    text-decoration:line-through;
    color:var(--gray);
    font-size:15px;
}

.rating{
    color:#fbbf24;
    margin-bottom:18px;
}

.add-to-cart{
    width:100%;
    padding:14px;
    border:none;
    border-radius:14px;
    background:linear-gradient(45deg,var(--accent),var(--accent2));
    color:white;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
}

.add-to-cart:hover{
    transform:translateY(-3px);
}

/* FLASH DEAL */

.deals{
    margin:100px 0;
}

.deal-container{
    display:grid;
    grid-template-columns:1fr 1fr;
    background:white;
    border-radius:30px;
    overflow:hidden;
    box-shadow:0 25px 60px rgba(0,0,0,0.08);
}

.deal-img{
    width:100%;
    height:100%;
    object-fit:cover;
}

.deal-content{
    padding:60px;
    display:flex;
    flex-direction:column;
    justify-content:center;
}

.timer-box{
    background:linear-gradient(45deg,var(--accent),var(--accent2));
    color:white;
    border-radius:18px;
    padding:15px;
    min-width:75px;
    box-shadow:0 10px 25px rgba(0,0,0,0.1);
}

/* TESTIMONIALS */

.testimonial-card{
    background:white;
    border-radius:25px;
    padding:35px;
    box-shadow:0 15px 40px rgba(0,0,0,0.06);
    transition:0.4s;
}

.testimonial-card:hover{
    transform:translateY(-8px);
}

/* NEWSLETTER */

.newsletter{
    background:linear-gradient(135deg,var(--primary),#1e293b);
    border-radius:30px;
    margin:80px auto;
    width:90%;
    padding:80px 30px;
}

.newsletter-form{
    display:flex;
    max-width:650px;
    margin:auto;
    background:white;
    border-radius:60px;
    overflow:hidden;
    padding:8px;
}

.newsletter-form input{
    flex:1;
    border:none;
    padding:18px;
    outline:none;
    font-size:16px;
}

.newsletter-form button{
    border:none;
    padding:18px 35px;
    border-radius:50px;
    background:linear-gradient(45deg,var(--accent),var(--accent2));
    color:white;
    font-weight:600;
    cursor:pointer;
}

/* FOOTER */

footer{
    background:#0f172a;
    color:white;
    padding:80px 0 30px;
}

.footer-container{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
    gap:40px;
}

.footer-col h3{
    margin-bottom:20px;
}

.footer-col ul{
    list-style:none;
}

.footer-col ul li{
    margin-bottom:12px;
}

.footer-col ul li a{
    text-decoration:none;
    color:#cbd5e1;
    transition:0.3s;
}

.footer-col ul li a:hover{
    color:var(--accent);
}

.social-links{
    display:flex;
    gap:15px;
    margin-top:20px;
}

.social-links a{
    width:42px;
    height:42px;
    border-radius:50%;
    background:rgba(255,255,255,0.08);
    display:flex;
    align-items:center;
    justify-content:center;
    color:white;
    transition:0.3s;
}

.social-links a:hover{
    background:linear-gradient(45deg,var(--accent),var(--accent2));
    transform:translateY(-4px);
}

/* ANIMATION */

@keyframes fadeUp{
    from{
        opacity:0;
        transform:translateY(40px);
    }
    to{
        opacity:1;
        transform:translateY(0);
    }
}

/* RESPONSIVE */

@media(max-width:992px){

    .hero h1{
        font-size:50px;
    }

    .deal-container{
        grid-template-columns:1fr;
    }
}

@media(max-width:768px){

    .hero h1{
        font-size:38px;
    }

    nav{
        display:none;
    }

    .search-bar{
        width:100%;
        margin-top:15px;
    }

    .newsletter-form{
        flex-direction:column;
        border-radius:20px;
    }

    .newsletter-form button{
        width:100%;
    }
}
