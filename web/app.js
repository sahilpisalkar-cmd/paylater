// PayLater Interactive Web App Engine
document.addEventListener('DOMContentLoaded', () => {
  // --- App State ---
  const state = {
    user: {
      name: 'Sahil Sharma',
      mobile: '+91 98765 43210',
      email: 'sahil@example.com',
      purchasingPower: 58500,
      cashbackBalance: 1240,
      cardNumber: '4352 •••• •••• 8892',
      revealedCardNumber: '4352 8841 9920 8892',
      cardExpiry: '09/29',
      cardCvv: '742',
      isCardFrozen: false,
      isCardRevealed: false,
      hidePurchasingPower: false,
      autopay: true,
      pin: '1234',
    },
    currentFilter: 'all',
    stores: [
      { id: 'st_1', name: 'Amazon India', cat: 'Electronics', cb: 4.5, icon: '📦', color: '#FF9900' },
      { id: 'st_2', name: 'Flipkart', cat: 'Fashion & Tech', cb: 5.0, icon: '🛍️', color: '#2874F0' },
      { id: 'st_3', name: 'Meesho', cat: 'Budget Style', cb: 6.5, icon: '👗', color: '#E91E63' },
      { id: 'st_4', name: 'Zomato', cat: 'Food & Dining', cb: 8.0, icon: '🍕', color: '#CB202D' },
      { id: 'st_5', name: 'Swiggy', cat: 'Groceries', cb: 7.5, icon: '⚡', color: '#FC8019' },
      { id: 'st_6', name: 'Airbnb', cat: 'Travel Stays', cb: 3.5, icon: '🏡', color: '#FF5A5F' },
      { id: 'st_7', name: 'Blinkit', cat: 'Quick 10m', cb: 5.5, icon: '🥦', color: '#FACC15' },
    ],
    purchases: [
      {
        id: 'pur_101',
        store: 'Amazon India',
        item: 'Sony WH-1000XM5 Wireless Headphones',
        total: 28990,
        plan: 'Pay in 4 (0% APR)',
        status: 'active',
        installments: [
          { date: '10 Nov 2026', amount: 7247.5, status: 'paid' },
          { date: '24 Nov 2026', amount: 7247.5, status: 'paid' },
          { date: '08 Dec 2026', amount: 7247.5, status: 'upcoming' },
          { date: '22 Dec 2026', amount: 7247.5, status: 'upcoming' },
        ]
      },
      {
        id: 'pur_102',
        store: 'Flipkart',
        item: 'Nike Air Zoom Pegasus 41',
        total: 11495,
        plan: 'Pay in 4 (0% APR)',
        status: 'active',
        installments: [
          { date: '15 Nov 2026', amount: 2873.75, status: 'paid' },
          { date: '29 Nov 2026', amount: 2873.75, status: 'upcoming' },
          { date: '13 Dec 2026', amount: 2873.75, status: 'upcoming' },
          { date: '27 Dec 2026', amount: 2873.75, status: 'upcoming' },
        ]
      },
      {
        id: 'pur_103',
        store: 'Zomato',
        item: 'Sushi & Gourmet Dinner for 2',
        total: 1450,
        plan: 'Pay in 30 Days (0% APR)',
        status: 'active',
        installments: [
          { date: '12 Dec 2026', amount: 1450, status: 'upcoming' },
        ]
      },
      {
        id: 'pur_104',
        store: 'Amazon India',
        item: 'Apple AirPods Pro (2nd Gen)',
        total: 24900,
        plan: 'Pay in 4 (0% APR)',
        status: 'paid',
        installments: [
          { date: '01 Oct 2026', amount: 6225, status: 'paid' },
          { date: '15 Oct 2026', amount: 6225, status: 'paid' },
          { date: '29 Oct 2026', amount: 6225, status: 'paid' },
          { date: '12 Nov 2026', amount: 6225, status: 'paid' },
        ]
      }
    ],
    goals: [
      {
        id: 'g_1',
        name: 'Trip to Dubai 🇦🇪',
        target: 150000,
        saved: 65000,
        icon: '✈️',
      },
      {
        id: 'g_2',
        name: 'New Car Down Payment 🚗',
        target: 500000,
        saved: 125000,
        icon: '🚗',
      }
    ],
    loyaltyCards: [
      { id: 'l_1', name: 'Starbucks Rewards', num: '6014 •••• 0921', color: '#006241' },
      { id: 'l_2', name: 'Shoppers Stop Citizen', num: '7721 •••• 8109', color: '#1E293B' },
    ],
    giftCards: [
      { id: 'gc_1', brand: 'Amazon Pay Gift Card', amount: 2000, code: 'AMZN-8910-KLPQ', color: '#FF9900' },
      { id: 'gc_2', brand: 'Zomato Dining Card', amount: 500, code: 'ZOMATO-EAT-500', color: '#CB202D' },
    ],
    chatMessages: [
      { role: 'bot', text: "Hi Sahil! 👋 I'm your PayLater AI Assistant. Ask me about your upcoming installments, credit limit, savings goals, or virtual card." }
    ]
  };

  // --- Currency Formatter ---
  function formatINR(val) {
    return '₹' + Math.round(val).toLocaleString('en-IN');
  }

  // --- Clock in Status Bar ---
  function updateTime() {
    const now = new Date();
    const hrs = String(now.getHours()).padStart(2, '0');
    const mins = String(now.getMinutes()).padStart(2, '0');
    const el = document.getElementById('statusTime');
    if (el) el.innerText = `${hrs}:${mins}`;
  }
  updateTime();
  setInterval(updateTime, 30000);

  // --- Navigation Tabs ---
  const navTabs = document.querySelectorAll('.nav-tab');
  const screens = document.querySelectorAll('.screen');

  navTabs.forEach(tab => {
    tab.addEventListener('click', () => {
      navTabs.forEach(t => t.classList.remove('active'));
      screens.forEach(s => s.classList.remove('active'));

      tab.classList.add('active');
      const targetId = tab.dataset.target;
      const targetScreen = document.getElementById(targetId);
      if (targetScreen) targetScreen.classList.add('active');
    });
  });

  // --- Purchasing Power & Masking ---
  const powerEl = document.getElementById('purchasingPowerValue');
  const toggleMaskBtn = document.getElementById('toggleMaskBtn');
  const hidePowerSwitch = document.getElementById('hidePowerSwitch');

  function renderPurchasingPower() {
    if (state.user.hidePurchasingPower) {
      powerEl.innerText = '••••••';
      if (hidePowerSwitch) hidePowerSwitch.checked = true;
    } else {
      powerEl.innerText = formatINR(state.user.purchasingPower);
      if (hidePowerSwitch) hidePowerSwitch.checked = false;
    }
  }

  toggleMaskBtn.addEventListener('click', () => {
    state.user.hidePurchasingPower = !state.user.hidePurchasingPower;
    renderPurchasingPower();
  });

  if (hidePowerSwitch) {
    hidePowerSwitch.addEventListener('change', (e) => {
      state.user.hidePurchasingPower = e.target.checked;
      renderPurchasingPower();
    });
  }

  // --- Theme Toggle ---
  const themeToggleBtn = document.getElementById('themeToggleBtn');
  const darkThemeSwitch = document.getElementById('darkThemeSwitch');

  function toggleTheme() {
    document.body.classList.toggle('dark-mode');
    const isDark = document.body.classList.contains('dark-mode');
    if (darkThemeSwitch) darkThemeSwitch.checked = isDark;
    if (themeToggleBtn) {
      themeToggleBtn.innerHTML = isDark
        ? '<span class="theme-icon">☀️</span> Light Mode'
        : '<span class="theme-icon">🌙</span> Dark Mode';
    }
  }

  themeToggleBtn.addEventListener('click', toggleTheme);
  if (darkThemeSwitch) darkThemeSwitch.addEventListener('change', toggleTheme);

  // --- Virtual Card Interactivity ---
  const vcCard = document.getElementById('virtualCard');
  const vcNumber = document.getElementById('vcNumber');
  const vcCvv = document.getElementById('vcCvv');
  const vcStatus = document.getElementById('vcStatus');
  const vcRevealBtn = document.getElementById('vcRevealBtn');
  const vcFreezeBtn = document.getElementById('vcFreezeBtn');

  function updateVirtualCardUI() {
    if (state.user.isCardFrozen) {
      vcCard.classList.add('frozen');
      vcStatus.innerText = 'FROZEN';
      vcFreezeBtn.innerText = '🔓';
      vcFreezeBtn.title = 'Unfreeze Card';
    } else {
      vcCard.classList.remove('frozen');
      vcStatus.innerText = 'ACTIVE';
      vcFreezeBtn.innerText = '❄️';
      vcFreezeBtn.title = 'Freeze Card';
    }

    if (state.user.isCardRevealed) {
      vcNumber.innerText = state.user.revealedCardNumber;
      vcCvv.innerText = state.user.cardCvv;
      vcRevealBtn.innerText = 'Hide Details';
    } else {
      vcNumber.innerText = state.user.cardNumber;
      vcCvv.innerText = '•••';
      vcRevealBtn.innerText = 'Reveal Details';
    }
  }

  vcFreezeBtn.addEventListener('click', () => {
    state.user.isCardFrozen = !state.user.isCardFrozen;
    updateVirtualCardUI();
  });

  vcRevealBtn.addEventListener('click', () => {
    if (!state.user.isCardRevealed) {
      openPinModal(() => {
        state.user.isCardRevealed = true;
        updateVirtualCardUI();
      });
    } else {
      state.user.isCardRevealed = false;
      updateVirtualCardUI();
    }
  });

  // --- Render Stores Carousel ---
  const storesContainer = document.getElementById('storesContainer');
  function renderStores() {
    storesContainer.innerHTML = '';
    state.stores.forEach(store => {
      const card = document.createElement('div');
      card.className = 'store-card';
      card.innerHTML = `
        <div class="store-logo-wrapper">
          <div class="store-icon-box">${store.icon}</div>
          <span class="cb-pill">${store.cb}% CB</span>
        </div>
        <div class="store-name">${store.name}</div>
        <div class="store-category">${store.cat}</div>
      `;
      card.addEventListener('click', () => {
        openCheckoutModal({
          storeName: store.name,
          item: `Shopping Cart at ${store.name}`,
          amount: 8500,
          cbRate: store.cb,
        });
      });
      storesContainer.appendChild(card);
    });
  }

  // --- Render Savings Goals ---
  const goalsContainer = document.getElementById('goalsContainer');
  function renderGoals() {
    goalsContainer.innerHTML = '';
    state.goals.forEach(goal => {
      const pct = Math.min(100, Math.round((goal.saved / goal.target) * 100));
      const card = document.createElement('div');
      card.className = 'goal-card';
      card.innerHTML = `
        <div class="goal-card-header">
          <div class="goal-icon">${goal.icon}</div>
          <div class="goal-info">
            <div class="goal-title">${goal.name}</div>
            <div class="goal-progress-sub">${formatINR(goal.saved)} of ${formatINR(goal.target)}</div>
          </div>
          <div class="goal-pct">${pct}%</div>
        </div>
        <div class="progress-bar-bg">
          <div class="progress-bar-fill" style="width: ${pct}%"></div>
        </div>
      `;
      card.addEventListener('click', () => {
        const deposit = prompt(`Deposit funds into ${goal.name}:`, '5000');
        if (deposit && !isNaN(deposit) && Number(deposit) > 0) {
          goal.saved += Number(deposit);
          renderGoals();
          alert(`Successfully deposited ${formatINR(deposit)} into ${goal.name}!`);
        }
      });
      goalsContainer.appendChild(card);
    });
  }

  // --- Render Purchases ---
  const purchasesListContainer = document.getElementById('purchasesListContainer');
  const filterChips = document.querySelectorAll('#paymentsFilterChips .chip');

  filterChips.forEach(chip => {
    chip.addEventListener('click', () => {
      filterChips.forEach(c => c.classList.remove('active'));
      chip.classList.add('active');
      state.currentFilter = chip.dataset.filter;
      renderPurchases();
    });
  });

  function renderPurchases() {
    purchasesListContainer.innerHTML = '';
    const filtered = state.currentFilter === 'all'
      ? state.purchases
      : state.purchases.filter(p => p.status === state.currentFilter);

    if (filtered.length === 0) {
      purchasesListContainer.innerHTML = `
        <div style="text-align:center; padding: 40px 20px; color: var(--text-muted);">
          <div style="font-size: 32px; margin-bottom: 8px;">🧾</div>
          <div>No purchases in this section.</div>
        </div>
      `;
      return;
    }

    filtered.forEach(p => {
      const remaining = p.installments
        .filter(i => i.status !== 'paid')
        .reduce((sum, i) => sum + i.amount, 0);

      const itemCard = document.createElement('div');
      itemCard.className = 'purchase-item';

      let timelineHtml = p.installments.map(inst => {
        const isPaid = inst.status === 'paid';
        return `
          <div class="installment-row">
            <span class="inst-status-icon">${isPaid ? '🟢' : '⚪'}</span>
            <span class="inst-date">${inst.date}</span>
            <span class="inst-amount" style="${isPaid ? 'text-decoration: line-through; opacity: 0.6;' : ''}">
              ${formatINR(inst.amount)}
            </span>
            ${!isPaid ? `<button class="inst-pay-btn" data-pur="${p.id}" data-amt="${inst.amount}">Pay Early</button>` : ''}
          </div>
        `;
      }).join('');

      itemCard.innerHTML = `
        <div class="purchase-header">
          <span class="purchase-store">${p.store}</span>
          <span class="status-badge status-${p.status}">${p.status}</span>
        </div>
        <div class="purchase-title">${p.item}</div>
        <div class="purchase-amount-row">
          <span class="purchase-total">${formatINR(p.total)}</span>
          ${remaining > 0 ? `<span class="purchase-remaining">Remaining: ${formatINR(remaining)}</span>` : ''}
        </div>
        <div class="installment-timeline">${timelineHtml}</div>
      `;
      purchasesListContainer.appendChild(itemCard);
    });

    // Attach Pay Early handlers
    purchasesListContainer.querySelectorAll('.inst-pay-btn').forEach(btn => {
      btn.addEventListener('click', (e) => {
        const purId = e.target.dataset.pur;
        const amt = Number(e.target.dataset.amt);
        openPinModal(() => {
          const purchase = state.purchases.find(p => p.id === purId);
          if (purchase) {
            const nextPending = purchase.installments.find(i => i.status !== 'paid');
            if (nextPending) {
              nextPending.status = 'paid';
              if (purchase.installments.every(i => i.status === 'paid')) {
                purchase.status = 'paid';
              }
              state.user.purchasingPower += amt;
              state.user.cashbackBalance += Math.round(amt * 0.01);
              renderPurchasingPower();
              renderPurchases();
              document.getElementById('cashbackBalance').innerText = formatINR(state.user.cashbackBalance);
              alert(`Paid ${formatINR(amt)} successfully! 1% early-bird cashback credited to your wallet.`);
            }
          }
        });
      });
    });
  }

  // --- Wallet Loyalty & Gift Cards ---
  const loyaltyContainer = document.getElementById('loyaltyListContainer');
  const giftCardsContainer = document.getElementById('giftCardsContainer');

  function renderWallet() {
    loyaltyContainer.innerHTML = '';
    state.loyaltyCards.forEach(card => {
      const el = document.createElement('div');
      el.className = 'goal-card';
      el.style.display = 'flex';
      el.style.alignItems = 'center';
      el.style.gap = '12px';
      el.innerHTML = `
        <div style="width:36px; height:36px; border-radius:8px; background:var(--primary-subtle); display:flex; align-items:center; justify-content:center; color:var(--primary); font-size:18px;">💳</div>
        <div style="flex:1;">
          <div style="font-weight:700; font-size:14px;">${card.name}</div>
          <div style="font-size:12px; color:var(--text-muted); font-family:monospace;">${card.num}</div>
        </div>
        <button style="background:none; border:none; cursor:pointer; color:var(--accent-rose); font-size:16px;" data-del="${card.id}">🗑️</button>
      `;
      el.querySelector('button').addEventListener('click', () => {
        state.loyaltyCards = state.loyaltyCards.filter(c => c.id !== card.id);
        renderWallet();
      });
      loyaltyContainer.appendChild(el);
    });

    giftCardsContainer.innerHTML = '';
    state.giftCards.forEach(gc => {
      const el = document.createElement('div');
      el.className = 'goal-card';
      el.style.display = 'flex';
      el.style.alignItems = 'center';
      el.style.gap = '12px';
      el.innerHTML = `
        <div style="width:36px; height:36px; border-radius:8px; background:#FEF3C7; display:flex; align-items:center; justify-content:center; color:#D97706; font-size:18px;">🎁</div>
        <div style="flex:1;">
          <div style="font-weight:700; font-size:14px;">${gc.brand}</div>
          <div style="font-size:12px; color:var(--primary); font-family:monospace; font-weight:700;">${gc.code}</div>
        </div>
        <div style="font-weight:800; font-size:15px;">${formatINR(gc.amount)}</div>
      `;
      giftCardsContainer.appendChild(el);
    });
  }

  // --- Add Loyalty Card Modal ---
  document.getElementById('addLoyaltyBtn').addEventListener('click', () => {
    const name = prompt('Enter Store / Brand Name (e.g. Reliance / Sephora):');
    if (!name) return;
    const num = prompt('Enter Member / Barcode Number:');
    if (!num) return;
    state.loyaltyCards.push({
      id: 'l_' + Date.now(),
      name,
      num: num.slice(0, 4) + ' •••• ' + num.slice(-4),
      color: '#6C2BD9'
    });
    renderWallet();
  });

  // --- AI Assistant Chat Engine ---
  const chatContainer = document.getElementById('chatMessagesContainer');
  const chatInput = document.getElementById('aiChatInput');
  const aiSendBtn = document.getElementById('aiSendBtn');
  const quickQuestionsBar = document.getElementById('quickQuestionsBar');

  const quickPrompts = [
    "What's due this week?",
    "How does Pay in 4 work?",
    "What is my purchasing power?",
    "How do I start a Dubai goal?",
    "How does the virtual card work?"
  ];

  quickPrompts.forEach(p => {
    const chip = document.createElement('button');
    chip.className = 'quick-chip';
    chip.innerText = p;
    chip.addEventListener('click', () => sendAiMessage(p));
    quickQuestionsBar.appendChild(chip);
  });

  function renderChat() {
    chatContainer.innerHTML = '';
    state.chatMessages.forEach(msg => {
      const bubble = document.createElement('div');
      bubble.className = `chat-bubble ${msg.role}`;
      bubble.innerText = msg.text;
      chatContainer.appendChild(bubble);
    });
    chatContainer.scrollTop = chatContainer.scrollHeight;
  }

  function sendAiMessage(text) {
    if (!text || !text.trim()) return;
    state.chatMessages.push({ role: 'user', text: text.trim() });
    renderChat();
    chatInput.value = '';

    setTimeout(() => {
      const reply = getAiResponse(text.toLowerCase());
      state.chatMessages.push({ role: 'bot', text: reply });
      renderChat();
    }, 400);
  }

  function getAiResponse(q) {
    if (q.includes('due') || q.includes('upcoming') || q.includes('next')) {
      return `You have an installment of ₹2,874 for 'Nike Air Zoom Pegasus 41' due today (29 Nov). You can tap 'Pay Early' in the Payments tab to settle with zero fees!`;
    }
    if (q.includes('pay in 4') || q.includes('how it works') || q.includes('split')) {
      return `Pay in 4 splits your cart into 4 equal bi-weekly payments with 0% interest! 💸\n\n• Pay 25% today at checkout\n• Remaining 3 payments charged every 14 days\n• 0 interest, 0 late fees with autopay\n• Available for orders up to ₹25,000`;
    }
    if (q.includes('power') || q.includes('limit') || q.includes('balance') || q.includes('spend')) {
      return `Your available purchasing power is ${formatINR(state.user.purchasingPower)}. You also have ${formatINR(state.user.cashbackBalance)} in cashback rewards ready to redeem!`;
    }
    if (q.includes('dubai') || q.includes('saving') || q.includes('goal')) {
      return `PayLater lets you set smart savings goals! ✈️\n\nYour 'Trip to Dubai' goal has ${formatINR(65000)} saved (43% completed). You can also link an international 5G travel eSIM from the 'More' tab!`;
    }
    if (q.includes('card') || q.includes('virtual') || q.includes('cvv')) {
      return `Your PayLater Virtual Card (${state.user.cardNumber}) is ready in your Wallet. Tap 'Reveal Details' and enter PIN 1234 to copy the card number & CVV for checkout anywhere online!`;
    }
    return `I'm here to help with your BNPL payments, virtual card, and savings! Try asking "What's due this week?" or "How does Pay in 4 work?"`;
  }

  aiSendBtn.addEventListener('click', () => sendAiMessage(chatInput.value));
  chatInput.addEventListener('keypress', (e) => {
    if (e.key === 'Enter') sendAiMessage(chatInput.value);
  });
  document.getElementById('clearChatBtn').addEventListener('click', () => {
    state.chatMessages = [
      { role: 'bot', text: "Chat history cleared. How can I help you today?" }
    ];
    renderChat();
  });

  // --- Modals Engine ---
  const modalOverlay = document.getElementById('modalOverlay');
  const allModals = document.querySelectorAll('.modal-card');

  function closeModal() {
    modalOverlay.classList.add('hidden');
    allModals.forEach(m => m.classList.add('hidden'));
  }

  modalOverlay.querySelectorAll('.close-modal-btn').forEach(btn => {
    btn.addEventListener('click', closeModal);
  });

  // --- PIN Modal ---
  let pinSuccessCallback = null;
  const pinModal = document.getElementById('pinModal');
  const pinDigits = document.querySelectorAll('.pin-digit');
  const confirmPinBtn = document.getElementById('confirmPinBtn');
  const pinErrorMsg = document.getElementById('pinErrorMsg');

  function openPinModal(onSuccess) {
    pinSuccessCallback = onSuccess;
    pinDigits.forEach(d => d.value = '');
    pinErrorMsg.classList.add('hidden');
    modalOverlay.classList.remove('hidden');
    allModals.forEach(m => m.classList.add('hidden'));
    pinModal.classList.remove('hidden');
    if (pinDigits[0]) pinDigits[0].focus();
  }

  pinDigits.forEach((digit, index) => {
    digit.addEventListener('input', (e) => {
      if (e.target.value.length === 1 && index < pinDigits.length - 1) {
        pinDigits[index + 1].focus();
      }
    });
    digit.addEventListener('keydown', (e) => {
      if (e.key === 'Backspace' && !e.target.value && index > 0) {
        pinDigits[index - 1].focus();
      }
    });
  });

  confirmPinBtn.addEventListener('click', () => {
    const entered = Array.from(pinDigits).map(d => d.value).join('');
    if (entered === state.user.pin) {
      closeModal();
      if (pinSuccessCallback) pinSuccessCallback();
    } else {
      pinErrorMsg.classList.remove('hidden');
    }
  });

  // --- Checkout Simulator Modal ---
  const checkoutModal = document.getElementById('checkoutModal');
  const checkoutBody = document.getElementById('checkoutBody');

  function openCheckoutModal({ storeName, item, amount, cbRate }) {
    const payIn4Amt = amount / 4;
    const emi6 = (amount * 1.07) / 6;

    checkoutBody.innerHTML = `
      <div style="margin-bottom:14px; padding:12px; background:var(--bg-main); border-radius:10px;">
        <div style="font-size:12px; color:var(--text-muted);">${storeName}</div>
        <div style="font-weight:700; font-size:15px; margin:2px 0;">${item}</div>
        <div style="font-weight:800; font-size:20px; color:var(--primary);">${formatINR(amount)}</div>
      </div>
      <label style="font-size:12px; font-weight:700; display:block; margin-bottom:8px;">CHOOSE REPAYMENT OPTION:</label>
      
      <!-- Option 1: Pay in 4 -->
      <div class="plan-quote-card selected" data-plan="pay_in_4">
        <div class="plan-title-row">
          <span>Pay in 4</span>
          <span style="color:var(--accent-mint);">0% Interest</span>
        </div>
        <div class="plan-desc">4 payments of ${formatINR(payIn4Amt)} every 2 weeks</div>
        <div class="plan-milestones">Today: ${formatINR(payIn4Amt)} • 14 Days: ${formatINR(payIn4Amt)} • 28 Days: ${formatINR(payIn4Amt)} • 42 Days: ${formatINR(payIn4Amt)}</div>
      </div>

      <!-- Option 2: Pay in 30 -->
      <div class="plan-quote-card" data-plan="pay_in_30">
        <div class="plan-title-row">
          <span>Pay in 30 Days</span>
          <span style="color:var(--accent-mint);">0% Interest</span>
        </div>
        <div class="plan-desc">Pay ${formatINR(amount)} in 30 days. Pay ₹0 today.</div>
      </div>

      <!-- Option 3: Monthly Installments -->
      <div class="plan-quote-card" data-plan="monthly">
        <div class="plan-title-row">
          <span>6 Months EMI</span>
          <span>14% APR</span>
        </div>
        <div class="plan-desc">6 monthly payments of ${formatINR(emi6)}/mo</div>
      </div>

      <!-- Option 4: Pay Now -->
      <div class="plan-quote-card" data-plan="pay_in_full">
        <div class="plan-title-row">
          <span>Pay in Full (100% Now)</span>
          <span>0%</span>
        </div>
        <div class="plan-desc">Immediate charge of ${formatINR(amount)} to virtual card</div>
      </div>

      <button id="submitCheckoutBtn" class="primary-btn" style="margin-top:16px;">Confirm & Pay ${formatINR(payIn4Amt)} Today</button>
    `;

    let selectedPlan = 'pay_in_4';
    const planCards = checkoutBody.querySelectorAll('.plan-quote-card');
    const submitBtn = checkoutBody.querySelector('#submitCheckoutBtn');

    planCards.forEach(c => {
      c.addEventListener('click', () => {
        planCards.forEach(p => p.classList.remove('selected'));
        c.classList.add('selected');
        selectedPlan = c.dataset.plan;
        if (selectedPlan === 'pay_in_4') {
          submitBtn.innerText = `Confirm & Pay ${formatINR(payIn4Amt)} Today`;
        } else if (selectedPlan === 'pay_in_30') {
          submitBtn.innerText = `Confirm Order (Pay ₹0 Today)`;
        } else if (selectedPlan === 'monthly') {
          submitBtn.innerText = `Confirm EMI (${formatINR(emi6)}/mo)`;
        } else {
          submitBtn.innerText = `Pay ${formatINR(amount)} in Full`;
        }
      });
    });

    submitBtn.addEventListener('click', () => {
      openPinModal(() => {
        // Record purchase
        const newPur = {
          id: 'pur_' + Date.now(),
          store: storeName,
          item: item,
          total: amount,
          plan: selectedPlan === 'pay_in_4' ? 'Pay in 4 (0% APR)' : (selectedPlan === 'pay_in_30' ? 'Pay in 30 Days' : 'Monthly EMI'),
          status: selectedPlan === 'pay_in_full' ? 'paid' : 'active',
          installments: selectedPlan === 'pay_in_4' ? [
            { date: 'Today', amount: payIn4Amt, status: 'paid' },
            { date: 'In 14 Days', amount: payIn4Amt, status: 'upcoming' },
            { date: 'In 28 Days', amount: payIn4Amt, status: 'upcoming' },
            { date: 'In 42 Days', amount: payIn4Amt, status: 'upcoming' },
          ] : [
            { date: 'In 30 Days', amount: amount, status: 'upcoming' }
          ]
        };

        state.purchases.unshift(newPur);
        state.user.purchasingPower -= (amount - (selectedPlan === 'pay_in_4' ? payIn4Amt : 0));
        const earnedCashback = Math.round(amount * (cbRate / 100));
        state.user.cashbackBalance += earnedCashback;

        renderPurchasingPower();
        renderPurchases();
        document.getElementById('cashbackBalance').innerText = formatINR(state.user.cashbackBalance);
        alert(`Order placed successfully with ${storeName}! Earned ${formatINR(earnedCashback)} cashback.`);
      });
    });

    modalOverlay.classList.remove('hidden');
    allModals.forEach(m => m.classList.add('hidden'));
    checkoutModal.classList.remove('hidden');
  }

  document.getElementById('quickCheckoutBtn').addEventListener('click', () => {
    openCheckoutModal({
      storeName: 'Amazon India',
      item: 'Apple iPhone 16 Pro (128GB)',
      amount: 119900,
      cbRate: 4.5
    });
  });

  // --- Add Savings Goal Modal ---
  const goalModal = document.getElementById('goalModal');
  const addGoalBtn = document.getElementById('addGoalBtn');
  const goalNameInput = document.getElementById('goalNameInput');
  const goalTargetInput = document.getElementById('goalTargetInput');
  const goalInitialInput = document.getElementById('goalInitialInput');
  const saveGoalBtn = document.getElementById('saveGoalBtn');

  addGoalBtn.addEventListener('click', () => {
    modalOverlay.classList.remove('hidden');
    allModals.forEach(m => m.classList.add('hidden'));
    goalModal.classList.remove('hidden');
  });

  document.querySelectorAll('.preset-btn').forEach(btn => {
    btn.addEventListener('click', () => {
      const p = btn.dataset.preset;
      if (p === 'dubai') {
        goalNameInput.value = 'Trip to Dubai 🇦🇪';
        goalTargetInput.value = 150000;
      } else if (p === 'swiss') {
        goalNameInput.value = 'Switzerland Vacation 🇨🇭';
        goalTargetInput.value = 250000;
      } else if (p === 'thai') {
        goalNameInput.value = 'Thailand Getaway 🇹🇭';
        goalTargetInput.value = 80000;
      } else if (p === 'car') {
        goalNameInput.value = 'New Car Down Payment 🚗';
        goalTargetInput.value = 500000;
      } else if (p === 'bike') {
        goalNameInput.value = 'Electric Superbike ⚡';
        goalTargetInput.value = 120000;
      }
    });
  });

  saveGoalBtn.addEventListener('click', () => {
    const name = goalNameInput.value || 'My Savings Goal';
    const target = Number(goalTargetInput.value) || 100000;
    const initial = Number(goalInitialInput.value) || 0;

    state.goals.unshift({
      id: 'g_' + Date.now(),
      name: name,
      target: target,
      saved: initial,
      icon: '🎯'
    });

    renderGoals();
    closeModal();
    alert(`Goal '${name}' created!`);
  });

  // --- Services Modals (Travel eSIM, Mobile Plans, Insights) ---
  const infoModal = document.getElementById('infoModal');
  const infoModalTitle = document.getElementById('infoModalTitle');
  const infoModalBody = document.getElementById('infoModalBody');

  function openInfoModal(title, htmlContent) {
    infoModalTitle.innerText = title;
    infoModalBody.innerHTML = htmlContent;
    modalOverlay.classList.remove('hidden');
    allModals.forEach(m => m.classList.add('hidden'));
    infoModal.classList.remove('hidden');
  }

  document.getElementById('openTravelPlansBtn').addEventListener('click', () => {
    openInfoModal('International Travel eSIM Plans', `
      <p style="font-size:13px; color:var(--text-muted); margin-bottom:12px;">Instant QR eSIM activation linkable to your travel savings goals:</p>
      <div style="border:1px solid var(--border-color); border-radius:10px; padding:12px; margin-bottom:8px;">
        <div style="font-weight:700;">🇦🇪 Dubai (UAE) 15GB 5G</div>
        <div style="font-size:12px; color:var(--text-muted);">10 Days Validity • Unlimited incoming calls</div>
        <div style="font-weight:800; color:var(--primary); margin-top:4px;">₹1,850</div>
      </div>
      <div style="border:1px solid var(--border-color); border-radius:10px; padding:12px; margin-bottom:8px;">
        <div style="font-weight:700;">🇨🇭 Switzerland 20GB Alpine 5G</div>
        <div style="font-size:12px; color:var(--text-muted);">14 Days Validity • Zurich, Geneva, Interlaken</div>
        <div style="font-weight:800; color:var(--primary); margin-top:4px;">₹2,890</div>
      </div>
      <div style="border:1px solid var(--border-color); border-radius:10px; padding:12px;">
        <div style="font-weight:700;">🇹🇭 Thailand Unlimited 5G</div>
        <div style="font-size:12px; color:var(--text-muted);">8 Days Validity • Bangkok, Phuket & Krabi</div>
        <div style="font-weight:800; color:var(--primary); margin-top:4px;">₹1,150</div>
      </div>
    `);
  });

  document.getElementById('openMobilePlansBtn').addEventListener('click', () => {
    openInfoModal('Mobile Recharge with PayLater', `
      <p style="font-size:13px; color:var(--text-muted); margin-bottom:12px;">Recharge now and split over 4 installments:</p>
      <div style="border:1px solid var(--border-color); border-radius:10px; padding:12px; margin-bottom:8px;">
        <div style="font-weight:700;">Jio True 5G - Hero 84 Days</div>
        <div style="font-size:12px; color:var(--text-muted);">2.0 GB/Day + Unlimited 5G + JioCinema</div>
        <div style="font-weight:800; color:var(--primary); margin-top:4px;">₹859</div>
      </div>
      <div style="border:1px solid var(--border-color); border-radius:10px; padding:12px;">
        <div style="font-weight:700;">Airtel 5G Plus - Entertainment 84 Days</div>
        <div style="font-size:12px; color:var(--text-muted);">2.0 GB/Day + Truly Unlimited 5G + Hotstar</div>
        <div style="font-weight:800; color:var(--primary); margin-top:4px;">₹979</div>
      </div>
    `);
  });

  document.getElementById('openInsightsBtn').addEventListener('click', () => {
    openInfoModal('Insights & Spending Analytics', `
      <div style="margin-bottom:12px;">
        <div style="font-size:12px; font-weight:700; margin-bottom:6px;">SPENDING BY CATEGORY</div>
        <div style="display:flex; height:20px; border-radius:6px; overflow:hidden;">
          <div style="width:60%; background:#6C2BD9;" title="Electronics 60%"></div>
          <div style="width:25%; background:#06B6D4;" title="Fashion 25%"></div>
          <div style="width:15%; background:#10B981;" title="Food 15%"></div>
        </div>
        <div style="display:flex; justify-content:space-between; font-size:11px; color:var(--text-muted); margin-top:6px;">
          <span>🟣 Electronics (60%)</span>
          <span>🔵 Fashion (25%)</span>
          <span>🟢 Food (15%)</span>
        </div>
      </div>
      <div style="padding:10px; background:var(--bg-main); border-radius:10px; font-size:13px;">
        <div><strong>Repayment Trust Score:</strong> 98/100 (Excellent)</div>
        <div style="margin-top:4px;"><strong>Total Cashback Earned:</strong> ₹3,840</div>
        <div style="margin-top:4px;"><strong>On-time Payment Rate:</strong> 100%</div>
      </div>
    `);
  });

  document.getElementById('openFaqBtn').addEventListener('click', () => {
    openInfoModal('Help Center & FAQs', `
      <div style="font-size:13px; line-height:1.5;">
        <h4 style="color:var(--primary);">What is Pay in 4?</h4>
        <p style="color:var(--text-muted); margin-bottom:12px;">Pay in 4 splits your purchase into 4 equal bi-weekly payments with 0% interest and 0 fees.</p>
        
        <h4 style="color:var(--primary);">What is my purchasing power?</h4>
        <p style="color:var(--text-muted); margin-bottom:12px;">Your purchasing power is your estimated available spend limit, starting at ₹75,000 for verified users.</p>
        
        <h4 style="color:var(--primary);">How do I start a savings goal?</h4>
        <p style="color:var(--text-muted);">Tap '+ New Goal' on the home tab to select a vacation template or vehicle goal.</p>
      </div>
    `);
  });

  document.getElementById('openSupportBtn').addEventListener('click', () => {
    alert('Connecting to PayLater Priority Support line... Average wait time: 30 seconds.');
  });

  document.getElementById('resetDemoBtn').addEventListener('click', () => {
    if (confirm('Reset prototype state to default seeds?')) {
      location.reload();
    }
  });

  document.getElementById('scanQrBtn').addEventListener('click', () => {
    alert('Camera QR Scanner active: Point at any BharatPe, Paytm, or UPI store QR code to pay with PayLater.');
  });

  document.getElementById('notifBtn').addEventListener('click', () => {
    alert('Notifications:\n• Upcoming: ₹2,874 for Nike Pegasus 41 due today\n• ₹574 cashback credited from Flipkart');
  });

  // --- Initial Render ---
  renderPurchasingPower();
  updateVirtualCardUI();
  renderStores();
  renderGoals();
  renderPurchases();
  renderWallet();
  renderChat();
});
