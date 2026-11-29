import { CalendarPlus } from "lucide-react";
import { Link } from "react-router-dom";

const SearchRoomsButton = () => {
    return (
        <Link
            to="/search-rooms" 
            className="inline-flex items-center justify-center bg-[#16a34a] gap-1.5 px-4 py-2 text-sm font-medium text-white rounded-full transition shadow-xs hover:bg-[#166534]" 
        >
        <CalendarPlus className="w-3.5 h-3.5"/>
            Boka rum
        </Link>
    );
};
export default SearchRoomsButton;