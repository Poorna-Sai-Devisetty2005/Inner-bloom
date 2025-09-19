// app_scripts.js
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

// All other JS functions (chatbot, community posts, modals, etc.)
// from the original file go here...