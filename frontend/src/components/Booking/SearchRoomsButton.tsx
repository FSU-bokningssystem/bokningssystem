import { CalendarPlus } from "lucide-react";
import { Link } from "react-router-dom";

const SearchRoomsButton = () => {
    return (
        <Link
            to="/search-rooms" 
            className="inline-flex items-center shrink-0 whitespace-nowrap p-2.5 sm:px-3 sm:py-2 gap-1.5 px-3 py-2 bg-[#16a34a] hover:bg-[#166534] text-white text-sm font-bold rounded-full transition shadow-xs cursor-pointer" 
            aria-label="Boka rum"
        >
        <CalendarPlus className="w-3.5 h-3.5"/>
        <span className="sm:hidden">Boka</span>
        <span className="hidden sm:inline">Boka rum</span>
        </Link>
    );
};
export default SearchRoomsButton;