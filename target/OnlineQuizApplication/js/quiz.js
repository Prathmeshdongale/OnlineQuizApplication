/**
 * Online Quiz Application - Quiz Timer & Navigation JS
 */

(function () {
  "use strict";

  /* =====================================================
     TIMER
     ===================================================== */
  const timerDisplay = document.getElementById("timer-display");
  const quizForm     = document.getElementById("quiz-form");

  if (timerDisplay && quizForm) {
    const totalSeconds = parseInt(timerDisplay.dataset.seconds, 10);
    let remaining = totalSeconds;

    function formatTime(secs) {
      const m = Math.floor(secs / 60).toString().padStart(2, "0");
      const s = (secs % 60).toString().padStart(2, "0");
      return `${m}:${s}`;
    }

    timerDisplay.textContent = formatTime(remaining);

    const interval = setInterval(function () {
      remaining--;
      timerDisplay.textContent = formatTime(remaining);

      if (remaining <= 60) {
        timerDisplay.classList.add("urgent");
        document.getElementById("timer-container").style.borderColor = "#C62828";
      }
      if (remaining <= 0) {
        clearInterval(interval);
        timerDisplay.textContent = "00:00";
        // Auto-submit
        const hidden = document.createElement("input");
        hidden.type  = "hidden";
        hidden.name  = "autoSubmit";
        hidden.value = "true";
        quizForm.appendChild(hidden);
        quizForm.submit();
      }
    }, 1000);

    // Warn on page unload
    window.addEventListener("beforeunload", function (e) {
      if (remaining > 0) {
        e.preventDefault();
        e.returnValue = "Your quiz is in progress. Leaving will not submit your answers.";
      }
    });

    // Remove beforeunload when form is intentionally submitted
    quizForm.addEventListener("submit", function () {
      window.removeEventListener("beforeunload", arguments.callee);
    });
  }

  /* =====================================================
     QUESTION NAVIGATION
     ===================================================== */
  const questions = document.querySelectorAll(".question-card");
  const navBtns   = document.querySelectorAll(".quiz-nav-btn");
  let currentIdx  = 0;

  function showQuestion(idx) {
    questions.forEach((q, i) => {
      q.style.display = i === idx ? "block" : "none";
    });
    navBtns.forEach((b, i) => {
      b.classList.toggle("current", i === idx);
    });
    currentIdx = idx;
    updateProgressBar();
  }

  function updateProgressBar() {
    const fill = document.getElementById("progress-fill");
    if (!fill) return;
    const answered = countAnswered();
    const pct = questions.length > 0 ? (answered / questions.length) * 100 : 0;
    fill.style.width = pct + "%";
    const label = document.getElementById("progress-label");
    if (label) label.textContent = `${answered} / ${questions.length} answered`;
  }

  function countAnswered() {
    let count = 0;
    questions.forEach(function (qCard) {
      const checked = qCard.querySelector("input[type='radio']:checked");
      if (checked) count++;
    });
    return count;
  }

  if (questions.length > 0) {
    showQuestion(0);

    // Nav button clicks
    navBtns.forEach(function (btn, i) {
      btn.addEventListener("click", function () {
        showQuestion(i);
      });
    });

    // Previous / Next buttons
    document.getElementById("btn-prev") &&
      document.getElementById("btn-prev").addEventListener("click", function () {
        if (currentIdx > 0) showQuestion(currentIdx - 1);
      });

    document.getElementById("btn-next") &&
      document.getElementById("btn-next").addEventListener("click", function () {
        if (currentIdx < questions.length - 1) showQuestion(currentIdx + 1);
      });

    // Mark nav button as answered when option is selected
    document.querySelectorAll(".option-label input[type='radio']").forEach(function (radio) {
      radio.addEventListener("change", function () {
        const qCard = this.closest(".question-card");
        const idx   = Array.from(questions).indexOf(qCard);
        if (idx >= 0) navBtns[idx] && navBtns[idx].classList.add("answered");
        updateProgressBar();
      });
    });

    updateProgressBar();
  }

  /* =====================================================
     SUBMIT CONFIRMATION
     ===================================================== */
  const submitBtn = document.getElementById("btn-submit-quiz");
  if (submitBtn) {
    submitBtn.addEventListener("click", function (e) {
      const answered = countAnswered();
      const total    = questions.length;
      const unanswered = total - answered;
      if (unanswered > 0) {
        const ok = confirm(
          `You have ${unanswered} unanswered question(s).\n\nSubmit anyway?`
        );
        if (!ok) e.preventDefault();
      }
    });
  }

  /* =====================================================
     DELETE CONFIRMATION
     ===================================================== */
  document.querySelectorAll(".confirm-delete").forEach(function (el) {
    el.addEventListener("click", function (e) {
      if (!confirm("Are you sure you want to delete this? This action cannot be undone.")) {
        e.preventDefault();
      }
    });
  });

  /* =====================================================
     FADE-IN ANIMATION
     ===================================================== */
  document.querySelectorAll(".fade-in").forEach(function (el) {
    el.style.opacity = "0";
    setTimeout(function () { el.style.opacity = ""; }, 10);
  });

})();
