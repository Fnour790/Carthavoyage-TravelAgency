import { useState, useRef, useEffect } from "react";
import { X, MessageCircle, ChevronRight, Send, ArrowLeft } from "lucide-react";
import { motion, AnimatePresence } from "framer-motion";

interface QA {
    q: string;
    a: string;
}

interface Category {
    id: string;
    label: string;
    content: QA[];
}

interface Message {
    id: number;
    type: "bot" | "user";
    text: string;
    time: string;
    showCategories?: boolean;
    showQuestions?: QA[];
    categoryId?: string;
    showBackButton?: boolean;
}

const CATEGORIES: Category[] = [
    {
        id: "about",
        label: "About CarthaVoyage",
        content: [
            {
                q: "What is CarthaVoyage?",
                a: "CarthaVoyage is a premier travel agency specializing in creating unforgettable travel experiences. We offer curated voyages, personalized itineraries, and exceptional customer service to make your dream vacations a reality.",
            },
            {
                q: "What makes CarthaVoyage unique?",
                a: "We combine local expertise with global reach, offering authentic experiences, 24/7 customer support, and carefully selected destinations that provide the best value for your money.",
            },
            {
                q: "Is CarthaVoyage a registered travel agency?",
                a: "Yes, CarthaVoyage is a fully licensed and registered travel agency, complying with all travel industry regulations and standards.",
            }
        ]
    },

    {
        id: "destinations",
        label: "Destinations",
        content: [
            {
                q: "What destinations do you offer?",
                a: "We offer a wide range of destinations including Paris, Tokyo, New York, London, Rome, Barcelona, Dubai, Sydney, and many more. Check our website for the complete list.",
            },
            {
                q: "Do you offer domestic travel?",
                a: "Yes, we offer both international and domestic travel packages. Contact us for specific domestic destination inquiries.",
            },
            {
                q: "Can I suggest a destination?",
                a: "Absolutely! We're always open to new destinations. Contact our customer service to suggest a location you'd like to visit.",
            }
        ]
    },

    {
        id: "bookings",
        label: "Bookings & Reservations",
        content: [
            {
                q: "How do I book a voyage?",
                a: "You can book directly through our website by browsing available voyages, selecting your preferred option, and completing the booking form with passenger details.",
            },
            {
                q: "Can I modify my booking?",
                a: "Yes, you can modify your booking depending on availability. Contact our support team at least 7 days before your departure date for modifications.",
            },
            {
                q: "How do I cancel a reservation?",
                a: "You can cancel your reservation through your account dashboard. Cancellation policies apply based on the time of cancellation. Pending reservations can be cancelled free of charge.",
            },
            {
                q: "What is your cancellation policy?",
                a: "Cancellations made 30+ days before departure receive 90% refund, 15-29 days receive 50% refund, and less than 15 days receive no refund. Contact support for特殊情况."
            }
        ]
    },

    {
        id: "payments",
        label: "Payments & Pricing",
        content: [
            {
                q: "What payment methods do you accept?",
                a: "We accept credit cards (Visa, Mastercard, American Express), debit cards, PayPal, and bank transfers. All payments are processed securely.",
            },
            {
                q: "Are there any hidden fees?",
                a: "No, the price you see includes all taxes and service fees. Optional services like travel insurance or special requests may have additional costs.",
            },
            {
                q: "Can I pay in installments?",
                a: "Yes, we offer flexible payment plans for bookings made at least 60 days in advance. A 30% deposit is required, with the remaining balance due 30 days before departure.",
            },
            {
                q: "Is my payment secure?",
                a: "Absolutely! We use industry-standard encryption and secure payment gateways to protect your financial information."
            }
        ]
    },

    {
        id: "voyages",
        label: "Voyages & Packages",
        content: [
            {
                q: "What types of voyages do you offer?",
                a: "We offer cultural tours, adventure trips, romantic getaways, family vacations, luxury escapes, and business travel packages.",
            },
            {
                q: "How long are the voyages?",
                a: "Voyage durations range from 3 to 14 days, depending on the destination and package. Check individual listings for specific durations.",
            },
            {
                q: "What's included in the package?",
                a: "Most packages include accommodation, breakfast, local transportation, and professional guides. Check each voyage's 'What's Included' section for details.",
            },
            {
                q: "Are flights included?",
                a: "International flights are generally not included, but we can help arrange them at an additional cost. Contact us for flight-inclusive packages."
            }
        ]
    },

    {
        id: "policies",
        label: "Policies & Terms",
        content: [
            {
                q: "What is your refund policy?",
                a: "Refunds are processed based on our cancellation policy. Approved refunds are processed within 7-14 business days to the original payment method.",
            },
            {
                q: "Do you offer travel insurance?",
                a: "Yes, we offer comprehensive travel insurance covering trip cancellation, medical emergencies, lost luggage, and more. Purchase during booking.",
            },
            {
                q: "What if the voyage is cancelled by CarthaVoyage?",
                a: "If we cancel a voyage, you'll receive a full refund or credit toward a future booking, plus a 10% discount on your next trip."
            }
        ]
    },

    {
        id: "account",
        label: "Account & Profile",
        content: [
            {
                q: "How do I create an account?",
                a: "Click on the 'Register' button on our website, fill in your details (name, email, password), and you'll have instant access to your account.",
            },
            {
                q: "How can I view my reservations?",
                a: "Log into your account and navigate to 'My Reservations' in your dashboard to see all your current and past bookings.",
            },
            {
                q: "I forgot my password. What should I do?",
                a: "Click on 'Forgot Password' on the login page and follow the instructions to reset your password via email.",
            },
            {
                q: "How do I update my profile information?",
                a: "Go to your account settings after logging in to update your name, email, phone number, or address."
            }
        ]
    },

    {
        id: "support",
        label: "Customer Support",
        content: [
            {
                q: "How can I contact customer support?",
                a: "You can reach us via email at support@carthavoyage.com, or through our live chat feature available on the website.",
            },
            {
                q: "What are your support hours?",
                a: "Our customer support team is available 24/7 to assist you with any questions or concerns.",
            },
            {
                q: "How quickly will I get a response?",
                a: "We typically respond to emails within 2-4 hours and live chat messages within minutes during business hours."
            }
        ]
    },

    {
        id: "technical",
        label: "Technical Support",
        content: [
            {
                q: "Is there a mobile app?",
                a: "Yes, CarthaVoyage offers a Progressive Web App (PWA) that can be installed on your device for a seamless mobile experience.",
            },
            {
                q: "How do I install the PWA?",
                a: "When visiting our website on your mobile browser, you'll see an option to 'Install App' or 'Add to Home Screen'. Follow the prompts to install.",
            },
            {
                q: "Will I receive notifications?",
                a: "Yes, once you install the PWA and enable notifications, you'll receive updates about your bookings, special offers, and important announcements.",
            },
            {
                q: "The website isn't loading properly. What should I do?",
                a: "Try clearing your browser cache, updating your browser, or using a different device. If problems persist, contact our technical support."
            }
        ]
    },

    {
        id: "emergency",
        label: "Emergency & Urgent Help",
        content: [
            {
                q: "What if I need emergency assistance during my trip?",
                a: "We provide 24/7 emergency support. Call our emergency hotline at +216 XX XXX XXX (provided in your booking confirmation) for immediate assistance.",
            },
            {
                q: "What happens if my flight is delayed?",
                a: "Contact our emergency support immediately. We'll help rearrange your airport transfers and adjust your itinerary when possible.",
            },
            {
                q: "I lost my passport. What should I do?",
                a: "Contact your embassy immediately, then call our emergency support. We'll help you with rescheduling and provide documentation for insurance claims."
            }
        ]
    }
];


function timestamp() {
    return new Date().toLocaleTimeString("en-US", {
        hour: "2-digit",
        minute: "2-digit",
        hour12: false,
    });
}

function BotMessage({ text, time, children }: { text: string; time?: string; children?: React.ReactNode }) {
    return (
        <motion.div
            initial={{ opacity: 0, x: -20 }}
            animate={{ opacity: 1, x: 0 }}
            className="flex flex-col gap-0.5 max-w-[85%]"
        >
            <div className="bg-white dark:bg-gray-800 rounded-xl rounded-tl-sm px-3 py-2 shadow-sm border border-gray-100 dark:border-gray-700 text-gray-700 dark:text-gray-300 text-xs leading-relaxed">
                {text}
                {children}
            </div>
            {time && <span className="text-[9px] text-gray-400 dark:text-gray-500 pl-1">{time}</span>}
        </motion.div>
    );
}

function UserMessage({ text, time }: { text: string; time?: string }) {
    return (
        <motion.div
            initial={{ opacity: 0, x: 20 }}
            animate={{ opacity: 1, x: 0 }}
            className="flex flex-col items-end gap-0.5 max-w-[85%] self-end"
        >
            <div className="bg-gradient-to-r from-blue-500 to-blue-600 text-white rounded-xl rounded-tr-sm px-3 py-2 text-xs leading-relaxed shadow-sm">
                {text}
            </div>
            {time && <span className="text-[9px] text-gray-400 dark:text-gray-500 pr-1">{time}</span>}
        </motion.div>
    );
}

function CategoryButton({ label, onClick }: { label: string; onClick: () => void }) {
    return (
        <motion.button
            whileHover={{ scale: 1.01 }}
            whileTap={{ scale: 0.98 }}
            onClick={onClick}
            className="w-full text-left px-3 py-2 rounded-lg border border-gray-200 dark:border-gray-700 bg-white dark:bg-gray-800 hover:border-blue-300 dark:hover:border-blue-500 hover:bg-blue-50 dark:hover:bg-blue-950/30 text-gray-700 dark:text-gray-300 text-xs font-medium transition-all duration-200 flex items-center justify-between group"
        >
            <span className="truncate">{label}</span>
            <ChevronRight className="w-3 h-3 text-gray-300 dark:text-gray-600 group-hover:text-blue-500 dark:group-hover:text-blue-400 group-hover:translate-x-0.5 transition-all duration-200 shrink-0 ml-2" />
        </motion.button>
    );
}

function QuestionButton({ label, onClick }: { label: string; onClick: () => void }) {
    return (
        <motion.button
            whileHover={{ scale: 1.01 }}
            whileTap={{ scale: 0.98 }}
            onClick={onClick}
            className="w-full text-left px-3 py-2 rounded-lg border border-gray-200 dark:border-gray-700 bg-white dark:bg-gray-800 hover:border-blue-300 dark:hover:border-blue-500 hover:bg-blue-50 dark:hover:bg-blue-950/30 text-gray-700 dark:text-gray-300 text-xs transition-all duration-200 flex items-center justify-between group"
        >
            <span className="line-clamp-2 text-left">{label}</span>
            <ChevronRight className="w-3 h-3 text-gray-300 dark:text-gray-600 group-hover:text-blue-500 dark:group-hover:text-blue-400 group-hover:translate-x-0.5 transition-all duration-200 shrink-0 ml-2" />
        </motion.button>
    );
}

export default function VoyageChatWidget() {
    const [open, setOpen] = useState<boolean>(false);
    const [isMobile, setIsMobile] = useState<boolean>(false);
    const [messages, setMessages] = useState<Message[]>([
        {
            id: 1,
            type: "bot",
            text: " Hi! How can I help ?",
            time: timestamp(),
            showCategories: true,
        },
    ]);

    const bottomRef = useRef<HTMLDivElement>(null);
    const [inputValue, setInputValue] = useState("");

    useEffect(() => {
        const checkMobile = () => {
            setIsMobile(window.innerWidth < 640);
        };
        checkMobile();
        window.addEventListener("resize", checkMobile);
        return () => window.removeEventListener("resize", checkMobile);
    }, []);

    useEffect(() => {
        bottomRef.current?.scrollIntoView({ behavior: "smooth" });
    }, [messages, open]);

    function pushMessage(msg: Omit<Message, "id">) {
        setMessages((prev) => [...prev, { id: Date.now() + Math.random(), ...msg }]);
    }

    function handleCategorySelect(cat: Category) {
        pushMessage({ type: "user", text: cat.label, time: timestamp() });

        setTimeout(() => {
            pushMessage({
                type: "bot",
                text: ` About "${cat.label}":`,
                time: timestamp(),
                showQuestions: cat.content,
                categoryId: cat.id,
            });
        }, 300);
    }

    function handleQuestionSelect(q: string, a: string) {
        pushMessage({ type: "user", text: q, time: timestamp() });
        setTimeout(() => {
            pushMessage({
                type: "bot",
                text: a,
                time: timestamp(),
                showBackButton: true,
            });
        }, 300);
    }

    function handleBack() {
        pushMessage({ type: "user", text: "← Back", time: timestamp() });
        setTimeout(() => {
            pushMessage({
                type: "bot",
                text: "Select a topic:",
                time: timestamp(),
                showCategories: true,
            });
        }, 300);
    }

    function handleSendMessage() {
        if (!inputValue.trim()) return;

        pushMessage({ type: "user", text: inputValue, time: timestamp() });

        setTimeout(() => {
            pushMessage({
                type: "bot",
                text: "Thanks! We'll respond soon. Check topics above for quick answers.",
                time: timestamp(),
                showBackButton: true,
            });
        }, 500);

        setInputValue("");
    }

    const handleKeyPress = (e: React.KeyboardEvent) => {
        if (e.key === "Enter" && !e.shiftKey) {
            e.preventDefault();
            handleSendMessage();
        }
    };

    return (
        <>
            {/* Chat Button */}
            <AnimatePresence>
                {!open && (
                    <motion.button
                        initial={{ scale: 0 }}
                        animate={{ scale: 1 }}
                        exit={{ scale: 0 }}
                        whileHover={{ scale: 1.1 }}
                        whileTap={{ scale: 0.9 }}
                        onClick={() => setOpen(true)}
                        className="fixed bottom-5 right-5 w-12 h-12 rounded-full bg-gradient-to-r from-blue-500 to-blue-600 hover:shadow-lg hover:shadow-blue-500/30 text-white shadow-lg flex items-center justify-center transition-all duration-200 z-50 group"
                        aria-label="Open chat"
                    >
                        <MessageCircle className="w-5 h-5 group-hover:scale-110 transition-transform" />
                    </motion.button>
                )}
            </AnimatePresence>

            {/* Chat Window */}
            <AnimatePresence>
                {open && (
                    <motion.div
                        initial={{ opacity: 0, scale: 0.9, y: 20 }}
                        animate={{ opacity: 1, scale: 1, y: 0 }}
                        exit={{ opacity: 0, scale: 0.9, y: 20 }}
                        transition={{ type: "spring", damping: 25 }}
                        className={`fixed z-50 flex flex-col overflow-hidden bg-white dark:bg-gray-900 shadow-xl border border-gray-100 dark:border-gray-800
                            ${isMobile
                                ? "bottom-5 right-5 left-5 w-auto h-[480px] rounded-xl"
                                : "bottom-5 right-5 w-[360px] h-[500px] rounded-xl"
                            }`}
                    >
                        {/* Header */}
                        <div className="bg-gradient-to-r from-blue-500 to-blue-600 px-3 py-2.5 flex items-center justify-between shrink-0">
                            <div className="flex items-center gap-2">
                                <div className="w-7 h-7 rounded-full bg-white/20 flex items-center justify-center">
                                    <MessageCircle className="w-3.5 h-3.5 text-white" />
                                </div>
                                <div>
                                    <span className="text-white font-semibold text-xs tracking-wide">
                                        CarthaVoyage
                                    </span>
                                    <div className="flex items-center gap-1 mt-0.5">
                                        <div className="w-1 h-1 rounded-full bg-emerald-400 animate-pulse" />
                                        <span className="text-white/80 text-[9px]">Online</span>
                                    </div>
                                </div>
                            </div>
                            <button
                                onClick={() => setOpen(false)}
                                className="text-white/80 hover:text-white hover:bg-white/10 transition-colors p-1 rounded-lg"
                                aria-label="Close"
                            >
                                <X className="w-4 h-4" />
                            </button>
                        </div>

                        {/* Messages Area */}
                        <div className="flex-1 overflow-y-auto bg-gray-50 dark:bg-gray-900 px-3 py-3 flex flex-col gap-2.5 scroll-smooth">
                            {messages.map((msg) => (
                                <div key={msg.id} className={`flex ${msg.type === "user" ? "justify-end" : "justify-start"}`}>
                                    {msg.type === "bot" ? (
                                        <BotMessage text={msg.text} time={msg.time}>
                                            {/* Category buttons */}
                                            {msg.showCategories && (
                                                <div className="mt-2.5 flex flex-col gap-1.5">
                                                    <p className="text-[9px] text-gray-400 dark:text-gray-500 font-medium uppercase tracking-wider">
                                                        Topics
                                                    </p>
                                                    <div className="space-y-1.5">
                                                        {CATEGORIES.map((cat) => (
                                                            <CategoryButton
                                                                key={cat.id}
                                                                label={cat.label}
                                                                onClick={() => handleCategorySelect(cat)}
                                                            />
                                                        ))}
                                                    </div>
                                                </div>
                                            )}

                                            {/* Question buttons */}
                                            {msg.showQuestions && (
                                                <div className="mt-2.5 flex flex-col gap-1.5">
                                                    <p className="text-[9px] text-gray-400 dark:text-gray-500 font-medium uppercase tracking-wider">
                                                        Questions
                                                    </p>
                                                    <div className="space-y-1.5">
                                                        {msg.showQuestions.map((item, i) => (
                                                            <QuestionButton
                                                                key={i}
                                                                label={item.q}
                                                                onClick={() => handleQuestionSelect(item.q, item.a)}
                                                            />
                                                        ))}
                                                    </div>
                                                </div>
                                            )}

                                            {/* Back button */}
                                            {msg.showBackButton && (
                                                <button
                                                    onClick={handleBack}
                                                    className="mt-2 text-blue-600 dark:text-blue-400 hover:text-blue-700 dark:hover:text-blue-300 text-[10px] font-medium flex items-center gap-1 transition-colors group"
                                                >
                                                    <ArrowLeft className="w-2.5 h-2.5 group-hover:-translate-x-0.5 transition-transform" />
                                                    Back
                                                </button>
                                            )}
                                        </BotMessage>
                                    ) : (
                                        <UserMessage text={msg.text} time={msg.time} />
                                    )}
                                </div>
                            ))}
                            <div ref={bottomRef} />
                        </div>

                        {/* Input Area */}
                        <div className="border-t border-gray-200 dark:border-gray-800 p-2.5 bg-white dark:bg-gray-900">
                            <div className="flex gap-2">
                                <input
                                    type="text"
                                    value={inputValue}
                                    onChange={(e) => setInputValue(e.target.value)}
                                    onKeyPress={handleKeyPress}
                                    placeholder="Message..."
                                    className="flex-1 px-2.5 py-1.5 text-xs border border-gray-200 dark:border-gray-700 bg-white dark:bg-gray-800 text-gray-700 dark:text-gray-300 rounded-lg focus:outline-none focus:border-blue-400 dark:focus:border-blue-500 focus:ring-1 focus:ring-blue-100 dark:focus:ring-blue-900 transition-all"
                                />
                                <button
                                    onClick={handleSendMessage}
                                    disabled={!inputValue.trim()}
                                    className="p-1.5 bg-gradient-to-r from-blue-500 to-blue-600 text-white rounded-lg hover:shadow-md transition-all disabled:opacity-50 disabled:cursor-not-allowed"
                                >
                                    <Send className="w-3.5 h-3.5" />
                                </button>
                            </div>
                        </div>
                    </motion.div>
                )}
            </AnimatePresence>
        </>
    );
}