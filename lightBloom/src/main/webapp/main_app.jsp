<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Check if the user is logged in by looking for the "username" attribute in the session.
    if (session.getAttribute("username") == null) {
        // If not logged in, redirect to the login page.
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return; // Stop further processing of the JSP.
    }
%>
<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Inner Bloom</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/styles.css">
    <script src="https://unpkg.com/lucide@latest"></script>
    <style>
        :root { --primary-color: #047857; }
        body { font-family: 'Inter', sans-serif; overflow: hidden; background: linear-gradient(to bottom right, #70aaaf, #315754); color: #1f2937; }
        .hero-bg { background-image: url('<%= request.getContextPath() %>/images/BG.png'); background-size: cover; background-position: center; }
        .screen { display: none; width: 100vw; height: 100vh; overflow-y: auto; }
        .screen.active { display: block; }
        .card { background-color: rgba(255, 255, 255, 0.85); border: 1px solid rgba(255, 255, 255, 1); border-radius: 1rem; box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06); transition: transform 0.2s, box-shadow 0.2s; }
        .card:hover { transform: translateY(-5px); box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05); }
        #app-header { background-color: rgba(255, 255, 255, 0.2); backdrop-filter: blur(10px); border-bottom: 1px solid rgba(255, 255, 255, 0.3); padding: 1rem 1.5rem; display: flex; align-items: center; justify-content: space-between; }
        #app-view { overflow-y: auto; padding: 1.5rem; height: calc(100vh - 80px); color: #1f2937; }
        .app-section.hidden { display: none; }
        .floating-btn { position: fixed; bottom: 2rem; right: 2rem; z-index: 50; }
        .back-btn { background-color: #fff; border: 1px solid #e2e8f0; border-radius: 9999px; padding: 0.5rem 1rem; display: inline-flex; align-items: center; gap: 0.5rem; color: #4a5568; font-weight: 500; transition: background-color 0.2s; }
        .back-btn:hover { background-color: #f7fafc; }
        .modal { position: fixed; top: 0; left: 0; width: 100%; height: 100%; background-color: rgba(0, 0, 0, 0.7); display: none; justify-content: center; align-items: center; z-index: 100; }
        .modal-content { background-color: #ffffff; padding: 2rem; border-radius: 0.5rem; max-width: 500px; width: 90%; position: relative; }
        .close-btn { position: absolute; top: 10px; right: 10px; font-size: 1.5rem; cursor: pointer; color: #1f2937; }
        .breathing-card { background-color: #f0fdf4; border-color: #dcfce7; color: #166534; transition: all 0.3s ease-in-out; animation: breathe 8s infinite cubic-bezier(0.65, 0.05, 0.36, 1); }
        @keyframes breathe { 0%, 100% { transform: scale(1); opacity: 0.8; } 50% { transform: scale(1.1); opacity: 1; } }
        .mood-selector { display: flex; justify-content: space-around; gap: 0.5rem; margin-bottom: 1.5rem; }
        .mood-btn { display: flex; flex-direction: column; align-items: center; cursor: pointer; padding: 0.75rem; border-radius: 0.75rem; border: 2px solid transparent; transition: all 0.2s; }
        .mood-btn:hover, .mood-btn.selected { background-color: #e2e8f0; border-color: var(--primary-color, #047857); }
        .mood-btn .emoji { font-size: 2.5rem; line-height: 1; }
        .main-card-grid { display: grid; grid-template-columns: repeat(1, minmax(0, 1fr)); gap: 1.5rem; }
        @media (min-width: 1024px) { .main-card-grid { grid-template-columns: repeat(5, minmax(0, 1fr)); gap: 1.5rem; padding-top: 1.5rem; } }
        .main-card-grid .card { padding: 1.5rem; }
        .main-card-grid .card .h3 { font-size: 1.25rem; }
        .app-section-content { position: relative; padding-top: 5rem; }
        .app-section-content .back-btn { position: absolute; top: 1.5rem; left: 1.5rem; }
    </style>
</head>
<body class="text-gray-800">
    <header id="app-header" class="bg-white/20 backdrop-blur-md border-b border-white/30 p-4 flex items-center justify-between text-white">
        <div class="flex items-center space-x-2">
            <img src="<%= request.getContextPath() %>/images/translogo.png" width="100" height="100">
            <span class="text-2xl font-bold">Inner Bloom</span>
        </div>
        <div class="flex space-x-4">
            <a href="#" onclick="showAppSection('section-profile')" class="font-medium">Profile</a>
            <a href="#" onclick="showAppSection('section-settings')" class="font-medium">Settings</a>
            <a href="<%= request.getContextPath() %>/LogoutServlet" class="font-medium text-red-300 hover:text-red-100">Logout</a>
        </div>
    </header>
    <div id="app-view" class="h-screen overflow-y-auto p-6">
        <div id="section-main-cards" class="app-section flex items-center justify-center h-full">
            <div class="container mx-auto px-4 sm:px-6 lg:px-8">
                <div class="main-card-grid grid lg:grid-cols-5 gap-6">
                    <div onclick="showAppSection('section-choice')" class="card p-6 flex flex-col items-center justify-center text-center cursor-pointer">
                        <i data-lucide="message-square" class="w-16 h-16 text-teal-600 mb-4"></i><h3 class="text-xl font-bold text-gray-800">Chatbot</h3>
                    </div>
                    <div onclick="showAppSection('section-community')" class="card p-6 flex flex-col items-center justify-center text-center cursor-pointer">
                        <i data-lucide="users" class="w-16 h-16 text-teal-600 mb-4"></i><h3 class="text-xl font-bold text-gray-800">Community</h3>
                    </div>
                    <div onclick="showAppSection('section-wellness')" class="card p-6 flex flex-col items-center justify-center text-center cursor-pointer">
                        <i data-lucide="leaf" class="w-16 h-16 text-teal-600 mb-4"></i><h3 class="text-xl font-bold text-gray-800">Relax</h3>
                    </div>
                    <div onclick="showAppSection('section-crisis')" class="card p-6 flex flex-col items-center justify-center text-center cursor-pointer">
                        <i data-lucide="alert-octagon" class="w-16 h-16 text-teal-600 mb-4"></i><h3 class="text-xl font-bold text-gray-800">Crisis</h3>
                    </div>
                    <div onclick="showAppSection('section-mood')" class="card p-6 flex flex-col items-center justify-center text-center cursor-pointer">
                        <i data-lucide="smile" class="w-16 h-16 text-teal-600 mb-4"></i><h3 class="text-xl font-bold text-gray-800">Mood Tracker</h3>
                    </div>
                </div>
            </div>
        </div>

        <div id="section-choice" class="app-section hidden h-full flex flex-col items-center justify-center text-center p-6 app-section-content">
            <button onclick="showAppSection('section-main-cards')" class="back-btn"><i data-lucide="arrow-left" class="w-4 h-4"></i> Back</button>
            <h2 class="text-3xl font-bold text-white mb-6">How would you like to connect?</h2>
            <div class="flex flex-col md:flex-row gap-8 w-full max-w-2xl">
                <div onclick="showAppSection('section-chat')" class="card p-8 flex-1 flex flex-col items-center cursor-pointer">
                    <i data-lucide="message-square-more" class="w-20 h-20 text-teal-600 mb-4"></i><h3 class="text-2xl font-bold text-gray-800">Talk to a Chatbot</h3>
                    <p class="text-sm text-gray-600 mt-2">Get instant support from our AI assistant.</p>
                </div>
                <div onclick="showAppSection('section-human')" class="card p-8 flex-1 flex flex-col items-center cursor-pointer">
                    <i data-lucide="phone" class="w-20 h-20 text-teal-600 mb-4"></i><h3 class="text-2xl font-bold text-gray-800">Talk to a Human</h3>
                    <p class="text-sm text-gray-600 mt-2">Connect with a professional therapist.</p>
                </div>
            </div>
        </div>

        <div id="section-chat" class="app-section hidden h-full app-section-content">
            <button onclick="showAppSection('section-choice')" class="back-btn"><i data-lucide="arrow-left" class="w-4 h-4"></i> Back</button>
            <div class="bg-white rounded-lg shadow-lg flex flex-col h-full mt-12">
                <div class="p-4 border-b border-gray-200 relative"><h2 class="text-xl font-bold text-gray-800 text-center">AI Chatbot</h2></div>
                <div id="chat-window" class="flex-1 p-4 space-y-4 overflow-y-auto">
                    <div class="flex justify-start">
                        <div class="bg-gray-200 text-gray-800 p-3 rounded-lg max-w-xs"><p>Hi there! I'm your Inner Bloom chatbot. How can I help you today?</p></div>
                    </div>
                </div>
                <div class="p-4 border-t border-gray-200">
                    <form id="chat-form" class="flex space-x-2">
                        <input type="text" id="chat-input" placeholder="Type a message..." class="flex-1 p-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-teal-500">
                        <button type="submit" class="bg-teal-600 text-white p-3 rounded-lg hover:bg-teal-700 transition-colors">Send</button>
                    </form>
                </div>
            </div>
        </div>

        <div id="section-human" class="app-section hidden h-full flex items-center justify-center p-6 app-section-content">
            <button onclick="showAppSection('section-choice')" class="back-btn"><i data-lucide="arrow-left" class="w-4 h-4"></i> Back</button>
            <div class="bg-white rounded-lg shadow-lg p-8 text-center max-w-xl">
                <h2 class="text-2xl font-bold text-gray-800 mb-4">Connect with a Therapist</h2>
                <p class="text-gray-600 mb-6">Our therapists are available for live sessions. Please click below to schedule a call or find a time that works for you.</p>
                <a href="#" class="bg-blue-600 text-white px-8 py-3 rounded-lg font-semibold hover:bg-blue-700 transition-colors">Schedule a Session</a>
            </div>
        </div>

        <div id="section-community" class="app-section hidden p-6 app-section-content">
            <button onclick="showAppSection('section-main-cards')" class="back-btn"><i data-lucide="arrow-left" class="w-4 h-4"></i> Back</button>
            <div class="card p-6 mt-12">
                <h2 class="text-2xl font-bold text-gray-800 mb-4">Community Forum</h2>
                <div class="bg-white p-6 rounded-lg mb-6">
                    <h3 class="font-semibold text-lg text-gray-800 mb-2">Create a New Post</h3>
                    <textarea id="post-input" class="w-full p-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-teal-500 resize-y" rows="3" placeholder="Share your thoughts with the community..."></textarea>
                    <button id="submit-post-btn" class="mt-4 bg-teal-600 text-white px-5 py-2.5 rounded-lg hover:bg-teal-700 transition-colors float-right">Post</button>
                </div>
                <div id="posts-container" class="space-y-4">
                    <div class="bg-white p-4 rounded-lg border border-gray-200">
                        <p class="text-sm font-semibold text-gray-700 mb-1">Jane Doe</p>
                        <p class="text-gray-800">Feeling much better after using the breathing exercises! Highly recommend trying it out.</p>
                        <p class="text-xs text-gray-500 mt-2">2 hours ago</p>
                    </div>
                    <div class="bg-white p-4 rounded-lg border border-gray-200">
                        <p class="text-sm font-semibold text-gray-700 mb-1">John Smith</p>
                        <p class="text-gray-800">The daily motivation quotes are so inspiring. What's everyone's favorite quote?</p>
                        <p class="text-xs text-gray-500 mt-2">5 hours ago</p>
                    </div>
                </div>
            </div>
        </div>

        <div id="section-wellness" class="app-section hidden p-6 app-section-content">
            <button onclick="showAppSection('section-main-cards')" class="back-btn"><i data-lucide="arrow-left" class="w-4 h-4"></i> Back</button>
            <div class="card p-6 mt-12">
                <h2 class="text-2xl font-bold mb-6 text-gray-800">Relax & Wellness Activities</h2>
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
                    <div class="bg-white p-6 rounded-2xl border border-gray-200 text-gray-800 shadow-md transform transition duration-300 hover:scale-105 hover:shadow-lg cursor-pointer" onclick="openModal('meditation-modal')">
                        <div class="flex flex-col items-center text-center">
                            <div class="bg-indigo-100 text-indigo-600 p-4 rounded-full mb-4"><svg xmlns="http://www.w3.org/2000/svg" class="h-10 w-10" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" /></svg></div>
                            <h3 class="text-xl font-semibold text-gray-800 mb-2">Meditation</h3>
                            <p class="text-gray-600">Guide yourself through calming practices to reduce stress and increase focus.</p>
                        </div>
                    </div>
                    <div class="bg-white p-6 rounded-2xl border border-gray-200 text-gray-800 shadow-md transform transition duration-300 hover:scale-105 hover:shadow-lg cursor-pointer" onclick="openModal('breathing-modal')">
                        <div class="flex flex-col items-center text-center">
                            <div class="bg-teal-100 text-teal-600 p-4 rounded-full mb-4"><svg xmlns="http://www.w3.org/2000/svg" class="h-10 w-10" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path d="M7 13h10a1 1 0 011 1v2a1 1 0 01-1 1H7a1 1 0 01-1-1v-2a1 1 0 011-1z" /><path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 12h16m-7 6h7" /></svg></div>
                            <h3 class="text-xl font-semibold text-gray-800 mb-2">Breathing Exercises</h3>
                            <p class="text-gray-600">Use simple breathing techniques to calm your nervous system and find balance.</p>
                        </div>
                    </div>
                    <div class="bg-white p-6 rounded-2xl border border-gray-200 text-gray-800 shadow-md transform transition duration-300 hover:scale-105 hover:shadow-lg cursor-pointer" onclick="openModal('sounds-modal')">
                        <div class="flex flex-col items-center text-center">
                            <div class="bg-blue-100 text-blue-600 p-4 rounded-full mb-4"><svg xmlns="http://www.w3.org/2000/svg" class="h-10 w-10" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M20.354 15.354A9 9 0 018.646 3.646 9.003 9.003 0 0012 21a9.003 9.003 0 008.354-5.646z" /></svg></div>
                            <h3 class="text-xl font-semibold text-gray-800 mb-2">Sleeping Sounds</h3>
                            <p class="text-gray-600">Listen to soothing soundscapes to help you fall asleep faster and get a restful night.</p>
                        </div>
                    </div>
                    <div class="bg-white p-6 rounded-2xl border border-gray-200 text-gray-800 shadow-md transform transition duration-300 hover:scale-105 hover:shadow-lg cursor-pointer" onclick="openModal('motivation-modal')">
                        <div class="flex flex-col items-center text-center">
                            <div class="bg-orange-100 text-orange-600 p-4 rounded-full mb-4"><svg xmlns="http://www.w3.org/2000/svg" class="h-10 w-10" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M13 10V3L4 14h7v7l9-11h-7z" /></svg></div>
                            <h3 class="text-xl font-semibold text-gray-800 mb-2">Daily Motivation</h3>
                            <p class="text-gray-600">Start your day with an uplifting quote or a short message to inspire a positive mindset.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div id="section-crisis" class="app-section hidden p-6 app-section-content">
            <button onclick="showAppSection('section-main-cards')" class="back-btn"><i data-lucide="arrow-left" class="w-4 h-4"></i> Back</button>
            <div class="card p-6 mt-12 text-gray-800">
                <h2 class="text-2xl font-bold mb-4">Crisis Support</h2>
                <p class="mb-6">If you are experiencing a crisis, please reach out immediately to one of the following resources. You are not alone.</p>
                <div class="space-y-4">
                    <div class="bg-white/90 border-l-4 border-red-500 p-4 rounded-lg shadow-sm" role="alert">
                        <h3 class="font-bold text-lg">National Crisis and Suicide Lifeline</h3>
                        <p class="mt-1">Call or text **988** anytime in the US and Canada.</p>
                    </div>
                    <div class="bg-white/90 border-l-4 border-blue-500 p-4 rounded-lg shadow-sm" role="alert">
                        <h3 class="font-bold text-lg">Crisis Text Line</h3>
                        <p class="mt-1">Text **HOME** to **741741** to connect with a crisis counselor.</p>
                    </div>
                    <div class="bg-white/90 border-l-4 border-yellow-500 p-4 rounded-lg shadow-sm" role="alert">
                        <h3 class="font-bold text-lg">The Trevor Project</h3>
                        <p class="mt-1">For LGBTQ youth. Call **1-866-488-7386** or text **START** to **678-678**.</p>
                    </div>
                </div>
            </div>
        </div>
        
        <div id="section-profile" class="app-section hidden p-6 app-section-content">
            <button onclick="showAppSection('section-main-cards')" class="back-btn"><i data-lucide="arrow-left" class="w-4 h-4"></i> Back</button>
            <div class="card p-6 mt-12 text-gray-800">
                <h2 class="text-2xl font-bold mb-4">My Profile</h2>
                <% String username = (String) session.getAttribute("username"); %>
                <div class="flex flex-col items-center text-center p-6 rounded-lg bg-gray-100">
                    <div class="w-24 h-24 rounded-full bg-teal-600 flex items-center justify-center text-white text-3xl font-bold mb-4">
                        <%= (username != null && !username.isEmpty()) ? username.substring(0, 1).toUpperCase() : "U" %>
                    </div>
                    <h3 class="text-2xl font-bold"> <%= (username != null) ? username : "Inner Bloom User" %></h3>
                    <p class="text-gray-600"><%= (username != null) ? username : "user@example.com" %></p>
                </div>
                <div class="mt-6 space-y-4">
                    <div id="report-section">
                        <h3 class="text-xl font-semibold mb-2">My Report</h3>
                        <div id="assessment-report" class="p-4 bg-gray-100 rounded-lg">
                            <p class="text-gray-600">Your report will appear here after you complete the test.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div id="section-settings" class="app-section hidden p-6 app-section-content">
            <button onclick="showAppSection('section-main-cards')" class="back-btn"><i data-lucide="arrow-left" class="w-4 h-4"></i> Back</button>
            <div class="card p-6 mt-12 text-gray-800">
                <h2 class="text-2xl font-bold mb-4">Settings</h2>
                <div class="space-y-6">
                    <div>
                        <h3 class="text-xl font-semibold mb-2">Theme Settings</h3>
                        <p class="text-gray-600 mb-2">Select a color theme for your app.</p>
                        <div class="flex space-x-2">
                            <button onclick="changeTheme('default')" class="w-8 h-8 rounded-full bg-teal-600 border-2 border-white focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-teal-600"></button>
                            <button onclick="changeTheme('dark')" class="w-8 h-8 rounded-full bg-gray-800 border-2 border-white focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-800"></button>
                            <button onclick="changeTheme('blue')" class="w-8 h-8 rounded-full bg-blue-600 border-2 border-white focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-600"></button>
                            <button onclick="changeTheme('purple')" class="w-8 h-8 rounded-full bg-purple-600 border-2 border-white focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-600"></button>
                            <button onclick="changeTheme('green')" class="w-8 h-8 rounded-full bg-green-600 border-2 border-white focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-600"></button>
                        </div>
                    </div>
                    <div>
                        <h3 class="text-xl font-semibold mb-2">Account Settings</h3>
                        <div class="space-y-2">
                            <a href="#" class="block p-4 bg-white/90 rounded-lg hover:bg-gray-100 transition-colors">Change Password</a>
                            <a href="#" class="block p-4 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors">Delete Account</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div id="section-assessment" class="app-section hidden p-6 app-section-content">
            <button onclick="showAppSection('section-main-cards')" class="back-btn"><i data-lucide="arrow-left" class="w-4 h-4"></i> Back</button>
            <div class="card p-6 mt-12 text-gray-800">
                <h2 class="text-2xl font-bold mb-4">Self-Assessment Test</h2>
                <p class="mb-4 text-gray-600">Answer these questions to get a quick report on your well-being.</p>
                <form id="assessment-form">
                    <div class="space-y-6">
                        <div>
                            <p class="font-semibold mb-2">1. How often have you felt down, depressed, or hopeless in the last two weeks?</p>
                            <label class="block"><input type="radio" name="q1" value="0" class="mr-2"> Not at all</label>
                            <label class="block"><input type="radio" name="q1" value="1" class="mr-2"> Several days</label>
                            <label class="block"><input type="radio" name="q1" value="2" class="mr-2"> More than half the days</label>
                            <label class="block"><input type="radio" name="q1" value="3" class="mr-2"> Nearly every day</label>
                        </div>
                        <div>
                            <p class="font-semibold mb-2">2. How often have you had trouble relaxing?</p>
                            <label class="block"><input type="radio" name="q2" value="0" class="mr-2"> Not at all</label>
                            <label class="block"><input type="radio" name="q2" value="1" class="mr-2"> Several days</label>
                            <label class="block"><input type="radio" name="q2" value="2" class="mr-2"> More than half the days</label>
                            <label class="block"><input type="radio" name="q2" value="3" class="mr-2"> Nearly every day</label>
                        </div>
                        <div>
                            <p class="font-semibold mb-2">3. How often have you felt restless or on edge?</p>
                            <label class="block"><input type="radio" name="q3" value="0" class="mr-2"> Not at all</label>
                            <label class="block"><input type="radio" name="q3" value="1" class="mr-2"> Several days</label>
                            <label class="block"><input type="radio" name="q3" value="2" class="mr-2"> More than half the days</label>
                            <label class="block"><input type="radio" name="q3" value="3" class="mr-2"> Nearly every day</label>
                        </div>
                    </div>
                    <button type="submit" class="mt-8 bg-teal-600 text-white px-5 py-2.5 rounded-lg hover:bg-teal-700 transition-colors">Submit Assessment</button>
                </form>
            </div>
        </div>

        <div id="section-mood" class="app-section hidden p-6 app-section-content">
            <button onclick="showAppSection('section-main-cards')" class="back-btn"><i data-lucide="arrow-left" class="w-4 h-4"></i> Back</button>
            <div class="card p-6 mt-12 text-gray-800">
                <h2 class="text-2xl font-bold mb-4">How are you feeling today?</h2>
                <div class="mood-selector">
                    <div class="mood-btn" data-mood="Awesome"><span class="emoji">😍</span><span class="text-sm font-medium mt-2">Awesome</span></div>
                    <div class="mood-btn" data-mood="Good"><span class="emoji">😊</span><span class="text-sm font-medium mt-2">Good</span></div>
                    <div class="mood-btn selected" data-mood="Okay"><span class="emoji">🙂</span><span class="text-sm font-medium mt-2">Okay</span></div>
                    <div class="mood-btn" data-mood="Bad"><span class="emoji">🙁</span><span class="text-sm font-medium mt-2">Bad</span></div>
                    <div class="mood-btn" data-mood="Awful"><span class="emoji">😩</span><span class="text-sm font-medium mt-2">Awful</span></div>
                </div>
                <div class="mb-6">
                    <label class="block font-semibold mb-2">Journal Entry</label>
                    <textarea id="mood-journal-entry" class="w-full p-3 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-teal-500 resize-y" rows="4" placeholder="Write about your day..."></textarea>
                </div>
                <button id="save-mood-btn" class="bg-teal-600 text-white px-5 py-2.5 rounded-lg hover:bg-teal-700 transition-colors">Save Entry</button>
                <div class="mt-8">
                    <h3 class="text-xl font-bold mb-4">Your Mood History</h3>
                    <div id="mood-history-container" class="space-y-4">
                        <div class="p-4 bg-gray-100 rounded-lg">
                            <div class="flex items-center mb-2"><span class="emoji mr-2">🙂</span><h4 class="font-bold text-lg">Okay</h4><span class="text-sm text-gray-500 ml-auto">September 17, 2025</span></div>
                            <p class="text-gray-700">Today was a pretty standard day. No major ups or downs.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <button id="assessment-float-btn" onclick="showAppSection('section-assessment')" class="floating-btn bg-teal-600 text-white p-4 rounded-full font-semibold shadow-lg">Self-Assessment</button>
    </div>
    <div id="meditation-modal" class="modal">
        <div class="modal-content text-center">
            <span class="close-btn" onclick="closeModal('meditation-modal')">&times;</span>
            <h3 class="text-2xl font-bold mb-4 text-gray-800">Guided Meditation</h3>
            <p id="meditation-timer" class="text-5xl font-bold mb-4 text-gray-800">10:00</p>
            <p id="meditation-text" class="text-lg text-gray-600 mb-6">Find a comfortable position and close your eyes.</p>
            <button id="meditation-btn" class="bg-teal-600 text-white px-6 py-3 rounded-lg hover:bg-teal-700 transition-colors">Start Session</button>
        </div>
    </div>
    <div id="breathing-modal" class="modal">
        <div class="modal-content text-center">
            <span class="close-btn" onclick="closeModal('breathing-modal')">&times;</span>
            <h3 class="text-2xl font-bold mb-4 text-gray-800">Breathing Exercise</h3>
            <div class="w-40 h-40 bg-teal-500 rounded-full mx-auto breathing-card"></div>
            <p id="breathing-guide" class="text-2xl font-bold mt-4 text-gray-800">Click to Begin</p>
            <button id="breathing-btn" class="bg-teal-600 text-white px-6 py-3 rounded-lg hover:bg-teal-700 transition-colors mt-4">Start</button>
        </div>
    </div>
    <div id="sounds-modal" class="modal">
        <div class="modal-content text-center">
            <span class="close-btn" onclick="closeModal('sounds-modal')">&times;</span>
            <h3 class="text-2xl font-bold mb-4 text-gray-800">Sleeping Sounds</h3>
            <div class="space-y-4">
                <button onclick="playSound('rain.mp3')" class="w-full bg-gray-100 text-left p-4 rounded-lg hover:bg-gray-200 transition-colors text-gray-800">Rain on a Tent</button>
                <button onclick="playSound('ocean.mp3')" class="w-full bg-gray-100 text-left p-4 rounded-lg hover:bg-gray-200 transition-colors text-gray-800">Ocean Waves</button>
                <button onclick="playSound('forest.mp3')" class="w-full bg-gray-100 text-left p-4 rounded-lg hover:bg-gray-200 transition-colors text-gray-800">Forest Night</button>
            </div>
            <audio id="audio-player" class="hidden" src=""></audio>
        </div>
    </div>
    <div id="motivation-modal" class="modal">
        <div class="modal-content text-center">
            <span class="close-btn" onclick="closeModal('motivation-modal')">&times;</span>
            <h3 class="text-2xl font-bold mb-4 text-gray-800">Daily Motivation</h3>
            <p id="quote-display" class="italic text-xl text-gray-700">"The only way to do great work is to love what you do." - Steve Jobs</p>
        </div>
    </div>
    <script>
        function showAppSection(sectionId) {
            document.querySelectorAll('.app-section').forEach(section => {
                section.classList.add('hidden');
            });
            document.getElementById(sectionId).classList.remove('hidden');
            const assessmentBtn = document.getElementById('assessment-float-btn');
            if (sectionId === 'section-main-cards') {
                assessmentBtn.classList.remove('hidden');
            } else {
                assessmentBtn.classList.add('hidden');
            }
        }
        function openModal(modalId) {
            document.getElementById(modalId).style.display = 'flex';
        }
        function closeModal(modalId) {
            document.getElementById(modalId).style.display = 'none';
        }
        let meditationInterval;
        let meditationTime = 600;
        const meditationTimer = document.getElementById('meditation-timer');
        const meditationText = document.getElementById('meditation-text');
        const meditationBtn = document.getElementById('meditation-btn');
        meditationBtn.addEventListener('click', () => {
            if (meditationBtn.textContent === 'Start Session') {
                meditationBtn.textContent = 'Pause Session';
                meditationText.textContent = 'Breathe in and out deeply.';
                meditationInterval = setInterval(() => {
                    meditationTime--;
                    const minutes = Math.floor(meditationTime / 60).toString().padStart(2, '0');
                    const seconds = (meditationTime % 60).toString().padStart(2, '0');
                    meditationTimer.textContent = `${minutes}:${seconds}`;
                    if (meditationTime <= 0) {
                        clearInterval(meditationInterval);
                        meditationText.textContent = 'Session complete. Take a moment to reflect.';
                        meditationBtn.textContent = 'Start Session';
                    }
                }, 1000);
            } else {
                clearInterval(meditationInterval);
                meditationBtn.textContent = 'Start Session';
                meditationText.textContent = 'Session paused. Ready to continue?';
            }
        });
        const breathingGuide = document.getElementById('breathing-guide');
        const breathingCircle = document.querySelector('.breathing-card');
        const breathingBtn = document.getElementById('breathing-btn');
        breathingBtn.addEventListener('click', () => {
            breathingBtn.style.display = 'none';
            let cycle = ['Inhale', 'Hold', 'Exhale'];
            let current = 0;
            const animate = () => {
                breathingGuide.textContent = cycle[current];
                if (cycle[current] === 'Inhale') {
                    breathingCircle.style.animation = 'breathe 4s infinite cubic-bezier(0.4, 0, 0.2, 1)';
                } else if (cycle[current] === 'Exhale') {
                    breathingCircle.style.animation = 'breathe 4s infinite cubic-bezier(0.4, 0, 0.2, 1) reverse';
                }
                current = (current + 1) % cycle.length;
            };
            animate();
            setInterval(animate, 4000);
        });
        const audioPlayer = document.getElementById('audio-player');
        let currentSound = null;
        function playSound(soundFile) {
            if (currentSound === soundFile) {
                audioPlayer.pause();
                currentSound = null;
            } else {
                audioPlayer.src = `https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.${soundFile}`;
                audioPlayer.play();
                currentSound = soundFile;
            }
        }
        const quotes = [
            "The best way to predict the future is to create it. - Peter Drucker",
            "The only way to do great work is to love what you do. - Steve Jobs",
            "Believe you can and you're halfway there. - Theodore Roosevelt",
            "The mind is everything. What you think you become. - Buddha",
            "What you get by achieving your goals is not as important as what you become by achieving your goals. - Zig Ziglar",
            "Your time is limited, don't waste it living someone else's life. - Steve Jobs"
        ];
        const quoteDisplay = document.getElementById('quote-display');
        document.querySelector('[onclick="openModal(\'motivation-modal\')"]').addEventListener('click', () => {
            const randomIndex = Math.floor(Math.random() * quotes.length);
            quoteDisplay.textContent = quotes[randomIndex];
        });
        const themes = {
            'default': { '--primary-color': '#047857', '--primary-hover-color': '#065f46', '--text-color': '#1f2937' },
            'dark': { '--primary-color': '#10b981', '--primary-hover-color': '#059669', '--text-color': '#f9fafb' },
            'blue': { '--primary-color': '#3b82f6', '--primary-hover-color': '#2563eb', '--text-color': '#1e3a8a' },
            'purple': { '--primary-color': '#8b5cf6', '--primary-hover-color': '#7c3aed', '--text-color': '#4c1d95' },
            'green': { '--primary-color': '#22c55e', '--primary-hover-color': '#16a34a', '--text-color': '#14532d' }
        };
        function changeTheme(themeName) {
            const theme = themes[themeName];
            for (const [key, value] of Object.entries(theme)) {
                document.documentElement.style.setProperty(key, value);
            }
        }
        const assessmentForm = document.getElementById('assessment-form');
        const assessmentReport = document.getElementById('assessment-report');
        assessmentForm.addEventListener('submit', (e) => {
            e.preventDefault();
            const formData = new FormData(assessmentForm);
            let score = 0;
            formData.forEach((value, key) => {
                score += parseInt(value);
            });
            let result = '';
            if (score <= 3) {
                result = 'You seem to be doing well. Keep up the good work and maintain your healthy habits!';
            } else if (score <= 6) {
                result = 'You may be experiencing some mild stress. Consider trying our wellness activities like meditation or mood tracking.';
            } else {
                result = 'You are experiencing significant distress. Please consider talking to a professional or reaching out to a crisis line for immediate support.';
            }
            assessmentReport.innerHTML = `
                <h4 class="font-bold text-lg mb-2">Assessment Result</h4>
                <p>Your total score is: ${score}</p>
                <p class="mt-2">${result}</p>
            `;
            showAppSection('section-profile');
        });
        const moodButtons = document.querySelectorAll('.mood-btn');
        const saveMoodBtn = document.getElementById('save-mood-btn');
        const journalEntryInput = document.getElementById('mood-journal-entry');
        const moodHistoryContainer = document.getElementById('mood-history-container');
        let selectedMood = 'Okay';
        const moodEmojis = {
            'Awesome': '😍',
            'Good': '😊',
            'Okay': '🙂',
            'Bad': '🙁',
            'Awful': '😩'
        };
        moodButtons.forEach(button => {
            button.addEventListener('click', () => {
                moodButtons.forEach(btn => btn.classList.remove('selected'));
                button.classList.add('selected');
                selectedMood = button.dataset.mood;
            });
        });
        saveMoodBtn.addEventListener('click', () => {
            const journalEntry = journalEntryInput.value.trim();
            if (journalEntry) {
                const date = new Date().toLocaleDateString('en-US', { year: 'numeric', month: 'long', day: 'numeric' });
                const newEntry = document.createElement('div');
                newEntry.className = 'p-4 bg-gray-100 rounded-lg';
                newEntry.innerHTML = `
                    <div class="flex items-center mb-2">
                        <span class="emoji mr-2">${moodEmojis[selectedMood]}</span>
                        <h4 class="font-bold text-lg">${selectedMood}</h4>
                        <span class="text-sm text-gray-500 ml-auto">${date}</span>
                    </div>
                    <p class="text-gray-700">${journalEntry}</p>
                `;
                moodHistoryContainer.prepend(newEntry);
                journalEntryInput.value = '';
                journalEntryInput.placeholder = 'Write about your day...';
            }
        });
        document.addEventListener('DOMContentLoaded', function() {
            lucide.createIcons();
            showAppSection('section-main-cards');
        });
    </script>
</body>
</html>