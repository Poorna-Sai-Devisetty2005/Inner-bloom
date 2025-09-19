<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inner Bloom - Mental Health Services</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(to top right, #5399a0, #3c7267);
            color: #1f2937;
        }
        .hero-bg {
            background-image: url('<%= request.getContextPath() %>/images/BG.png');
            background-size: cover;
            background-position: center;
        }
    </style>
</head>
<body class="text-gray-800">

    <header id="header" class="bg-white/80 backdrop-blur-md fixed top-0 left-0 right-0 z-50 transition-all duration-300 shadow-sm">
        <div class="container mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex items-center justify-between h-20">
                <a href="<%= request.getContextPath() %>/" class="flex items-center space-x-2">
                    <img src="<%= request.getContextPath() %>/images/translogo.png" width="100" height="100" viewBox="0 0 100 100" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="text-teal-600">
                    <span class="text-2xl font-bold text-gray-800">Inner Bloom</span>
                </a>
                
                <a href="<%= request.getContextPath() %>/login.jsp" class="bg-teal-600 text-white px-5 py-2.5 rounded-full hover:bg-teal-700 transition-all duration-300 font-semibold shadow">Get Started</a>
            </div>
        </div>
    </header>

    <main>
        <section class="relative hero-bg pt-40 pb-24 text-white">
            <div class="absolute inset-0 bg-black/50"></div>
            <div class="container mx-auto px-4 sm:px-6 lg:px-8 relative text-center">
                <h1 class="text-4xl md:text-6xl font-extrabold mb-4 leading-tight tracking-tight">Find Your Inner Peace and Strength</h1>
                <p class="max-w-3xl mx-auto text-lg md:text-xl text-white/90 mb-8">We are a team of dedicated professionals providing compassionate and evidence-based mental health services.</p>
                <a href="<%= request.getContextPath() %>/login.jsp" class="bg-white text-teal-600 px-8 py-3 rounded-full text-lg font-semibold hover:bg-gray-100 transition-all duration-300 shadow-lg transform hover:scale-105">Talk to Us</a>
            </div>
        </section>

        <section id="about" class="py-20 md:py-28 bg-white">
            <div class="container mx-auto px-4 sm:px-6 lg:px-8">
                <div class="grid md:grid-cols-2 gap-12 items-center">
                    <div class="order-2 md:order-1">
                        <h2 class="text-3xl md:text-4xl font-bold text-gray-800 mb-6">About Inner Bloom</h2>
                        <p class="text-gray-600 mb-4 leading-relaxed">Inner Bloom is founded on the belief that everyone deserves access to quality mental health care. Our mission is to provide a safe, non-judgmental, and supportive environment where individuals can explore their challenges, develop coping strategies, and cultivate lasting well-being.</p>
                        <p class="text-gray-600 leading-relaxed">Our team of licensed therapists specializes in a variety of evidence-based approaches, ensuring that you receive a personalized treatment plan tailored to your unique needs and goals. We are committed to empowering you on your journey towards a healthier, more fulfilling life.</p>
                    </div>
                    <div class="order-1 md:order-2">
                        <img src="<%= request.getContextPath() %>/images/logo.png" alt="A welcoming therapy space" class="rounded-2xl shadow-xl w-full h-auto object-cover">
                    </div>
                </div>
            </div>
        </section>

        <section id="contact" class="py-20 md:py-28 bg-teal-700 text-white">
            <div class="container mx-auto px-4 sm:px-6 lg:px-8 text-center">
                <h2 class="text-3xl md:text-4xl font-bold mb-4">Ready to Start Your Journey?</h2>
                <p class="max-w-2xl mx-auto text-lg text-teal-100 mb-8">Taking the first step is a sign of strength. We're here to support you. Reach out today to schedule a consultation.</p>
                <a href="<%= request.getContextPath() %>/login.jsp" class="bg-white text-teal-700 px-8 py-3 rounded-full text-lg font-semibold hover:bg-gray-100 transition-all duration-300 shadow-lg transform hover:scale-105">Get Started</a>
            </div>
        </section>

        <footer class="bg-gray-800 text-white">
            <div class="container mx-auto px-4 sm:px-6 lg:px-8 py-16">
                <div class="grid md:grid-cols-3 gap-8">
                    <div class="col-span-1">
                        <a href="<%= request.getContextPath() %>/" class="flex items-center space-x-2 mb-4">
                            <img src="<%= request.getContextPath() %>/images/translogo.png" width="100" height="100" viewBox="0 0 100 100" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="text-teal-400">
                            <span class="text-2xl font-bold text-white">Inner Bloom</span>
                        </a>
                        <p class="text-gray-400">Your partner in mental wellness and personal growth.</p>
                    </div>
                    <div>
                        <h4 class="font-semibold text-lg mb-4">Quick Links</h4>
                        <ul class="space-y-2">
                            <li><a href="#about" class="text-gray-400 hover:text-white">About Us</a></li>
                            <li><a href="#contact" class="text-gray-400 hover:text-white">Contact</a></li>
                            <li><a href="#" class="text-gray-400 hover:text-white">Privacy Policy</a></li>
                        </ul>
                    </div>
                    <div>
                        <h4 class="font-semibold text-lg mb-4">Contact Info</h4>
                        <ul class="space-y-2 text-gray-400">
                            <li class="flex items-start"><i data-lucide="map-pin" class="w-5 h-5 mr-3 mt-1 text-teal-400"></i><span>Vijayawada, Andhra Pradesh</span></li>
                            <li class="flex items-center"><i data-lucide="phone" class="w-5 h-5 mr-3 text-teal-400"></i><span>8341276449</span></li>
                            <li class="flex items-center"><i data-lucide="mail" class="w-5 h-5 mr-3 text-teal-400"></i><span>mounikasaiy23@gmail.com</span></li>
                        </ul>
                    </div>
                </div>
                <div class="mt-12 pt-8 border-t border-gray-700 text-center text-gray-500">
                    <p>&copy; 2024 Inner Bloom. All Rights Reserved.</p>
                </div>
            </div>
        </footer>
    </main>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            lucide.createIcons();
        });
    </script>
</body>
</html>