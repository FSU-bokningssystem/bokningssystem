import { NavLink } from "react-router-dom";
import type { roomData } from "../../types/types";
import { DoorOpen } from "lucide-react";

const RoomListItem = ({
  houseId,
  room,
}: {
  houseId: number;
  room: roomData;
}) => {
  return (
    <li className="relative group">
      <NavLink
        to={`/houses/${houseId}/${room.roomNumber}`}
        className={({ isActive }) =>
          `flex items-center gap-3 px-4 py-3 rounded-lg transition-all duration-150 font-medium text-sm ${
            isActive
              ? "bg-[#0058a3] text-white shadow-xs font-semibold"
              : "text-gray-700 bg-white hover:bg-gray-100 border border-gray-200"
          }`
        }
      >
        <DoorOpen className="w-4 h-4 shrink-0" />
        <span className="truncate">{room.name}</span>
      </NavLink>

      {/* Tooltip som visas vid hover om rummets beskrivning finns */}
      {room.description && (
        <div
          role="tooltip"
          className="invisible opacity-0 group-hover:visible group-hover:opacity-100 transition-opacity duration-150 
                     absolute left-0 bottom-full mb-1.5 z-50 w-max max-w-xs 
                     px-3 py-1.5 bg-gray-900 text-white text-xs rounded-lg shadow-lg pointer-events-none"
        >
          {room.description}
          {/* Pil nedåt mot rumsnamnet */}
          <div className="absolute left-4 top-full border-4 border-transparent border-t-gray-900" />
        </div>
      )}
    </li>
  );
};

export default RoomListItem;