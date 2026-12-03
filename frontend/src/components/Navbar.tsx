import { useState, useRef, useEffect } from "react";
import { Menu, X, User, ChevronDown, ShieldAlert, LogOut } from "lucide-react";
import { NavLink, useLocation, useNavigate } from "react-router-dom";
import OrganizationSelector from "./OrganizationSelector";
import { useAuth } from "../context/AuthContext";

export const navLinks = [
    { id: "", title: "Hem" },
    { id: "users", title: "Medlemmar" },
    { id: "houses", title: "Hus" },
    { id: "bookings", title: "Mina Bokningar" },
];

export const Navbar = () => {
    const [toggle, setToggle] = useState(false);
    const [adminDropdown, setAdminDropdown] = useState(false);
    const dropdownRef = useRef<HTMLDivElement>(null);
    const { currentUser, userRole, logout } = useAuth();

    const isSystemAdmin =
    userRole?.toUpperCase() === "ADMIN" ||
    userRole?.toUpperCase() === "ROLE_ADMIN";

    useEffect(() => {
        const handleClickOutside = (event: MouseEvent) => {
            if (
                dropdownRef.current &&
                !dropdownRef.current.contains(event.target as Node)
            ) {
                setAdminDropdown(false);
            }
        };
        document.addEventListener("mousedown", handleClickOutside);
        return () =>
            document.removeEventListener("mousedown", handleClickOutside);
    }, []);

    const { pathname } = useLocation();
    const navigate = useNavigate();

    const handleLogout = () => {
        logout();
        navigate("/login");
    };
    if (pathname === "/login" || pathname === "/register") return null;

    return (
        <header className="w-full bg-white border-b border-gray-200 sticky top-0 z-40 shadow-xs">
            <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 flex justify-between items-center gap-4">
                {/* Vänster: Logotyp */}
                <div className="flex items-center gap-6 shrink-0">
                    <NavLink
                        to="/"
                        className="flex items-center gap-2 shrink-0"
                    >
                        <div className="bg-[#0058a3] text-[#ffdb00] font-black px-3 py-1 rounded text-xl tracking-wider select-none">
                            LOGOTYPE
                        </div>
                    </NavLink>

                    {/* Desktop Navigation */}
                    <nav className="hidden lg:flex items-center gap-1">
                        {navLinks.map(nav => {
                            const path = nav.id === "" ? "/" : `/${nav.id}`;
                            return (
                                <NavLink
                                    key={nav.id || "home"}
                                    to={path}
                                    className={({ isActive }) =>
                                        `px-3.5 py-2 rounded-full font-medium text-sm whitespace-nowrap transition-colors ${
                                            isActive
                                                ? "bg-[#0058a3] text-white"
                                                : "text-gray-700 hover:bg-gray-100"
                                        }`
                                    }
                                >
                                    {nav.title}
                                </NavLink>
                            );
                        })}

                        {/* Systemadmin Dropdown */}
                        {isSystemAdmin && (
                        <div className="relative" ref={dropdownRef}>
                            <button
                                type="button"
                                onClick={() => setAdminDropdown(!adminDropdown)}
                                className="flex items-center gap-1.5 px-3.5 py-2 rounded-full font-medium text-sm text-gray-700 hover:bg-gray-100 transition-colors focus:outline-none whitespace-nowrap"
                            >
                                <ShieldAlert className="w-4 h-4 text-[#0058a3] shrink-0" />
                                <span>Systemadmin</span>
                                <ChevronDown className="w-3.5 h-3.5 text-gray-500 shrink-0" />
                            </button>

                            {adminDropdown && (
                                <div className="absolute left-0 mt-2 w-48 bg-white border border-gray-200 rounded-lg shadow-lg py-1 z-50">
                                    <NavLink
                                        to="/create-organization"
                                        onClick={() => setAdminDropdown(false)}
                                        className="block px-4 py-2.5 text-sm text-gray-700 hover:bg-gray-100 transition-colors whitespace-nowrap"
                                    >
                                        Lägg till organisation
                                    </NavLink>
                                </div>
                            )}
                        </div>
                        )}
                        <button
                            type="button"
                            onClick={handleLogout}
                            className="flex items-center gap-1.5 px-3 py-2 rounded-full text-xs font-semibold text-gray-700 hover:bg-gray-100 border border-gray-200 transition-colors whitespace-nowrap"
                        >
                            <LogOut className="w-3.5 h-3.5 shrink-0" />
                            Logga ut
                        </button>
                    </nav>
                </div>

                {/* Högersektion */}
                <div className="hidden lg:flex items-center gap-3 shrink-0">
                    <OrganizationSelector />

                    {currentUser && (
                        <div className="flex items-center gap-1.5 text-xs font-semibold text-gray-700 bg-gray-100 px-3 py-2 rounded-full border border-gray-200 whitespace-nowrap">
                            <User className="w-3.5 h-3.5 text-gray-500 shrink-0" />
                            <span>
                                {currentUser.firstName} {currentUser.lastName}
                            </span>
                        </div>
                    )}
                </div>

                {/* Mobilknapp */}
                <div className="lg:hidden flex items-center gap-2">
                    <OrganizationSelector />
                    <button
                        type="button"
                        onClick={() => setToggle(prev => !prev)}
                        className="p-2 rounded-full text-gray-700 hover:bg-gray-100 focus:outline-none"
                        aria-label="Toggle Menu"
                    >
                        {toggle ? (
                            <X className="w-6 h-6" />
                        ) : (
                            <Menu className="w-6 h-6" />
                        )}
                    </button>
                </div>
            </div>

            {/* Mobilmenyn */}
            {toggle && (
                <div className="lg:hidden bg-white border-b border-gray-200 px-4 pt-2 pb-4 space-y-1 shadow-lg">
                    {currentUser && (
                        <div className="flex items-center gap-2 px-4 py-2 text-xs font-semibold text-gray-600 bg-gray-50 rounded-lg border border-gray-100 mb-2">
                            <User className="w-4 h-4 text-gray-400 shrink-0" />
                            <span className="truncate">
                                Inloggad som: {currentUser.firstName}{" "}
                                {currentUser.lastName}
                            </span>
                        </div>
                    )}

                    {navLinks.map(nav => {
                        const path = nav.id === "" ? "/" : `/${nav.id}`;
                        return (
                            <NavLink
                                key={nav.id || "home"}
                                to={path}
                                onClick={() => setToggle(false)}
                                className={({ isActive }) =>
                                    `block px-4 py-3 rounded-lg text-base font-medium transition-colors ${
                                        isActive
                                            ? "bg-[#0058a3] text-white"
                                            : "text-gray-700 hover:bg-gray-100"
                                    }`
                                }
                            >
                                {nav.title}
                            </NavLink>
                        );
                    })}

                    {isSystemAdmin && (
                    <div className="border-t border-gray-100 pt-2 mt-2">
                        <span className="block px-4 py-1 text-xs font-semibold uppercase tracking-wider text-gray-400">
                            Systemadmin
                        </span>
                        <NavLink
                            to="/create-organization"
                            onClick={() => setToggle(false)}
                            className="block px-4 py-2.5 text-base font-medium text-gray-700 hover:bg-gray-100 rounded-lg"
                        >
                            Lägg till organisation
                        </NavLink>
                    </div>
                    )}
                    
                    <button
                        type="button"
                        onClick={() => {
                            setToggle(false);
                            handleLogout();
                        }}
                        className="flex w-full items-center gap-2 px-4 py-3 rounded-lg text-base font-medium text-gray-700 hover:bg-gray-100"
                    >
                        <LogOut className="w-5 h-5" />
                        Logga ut
                    </button>
                </div>
            )}
        </header>
    );
};