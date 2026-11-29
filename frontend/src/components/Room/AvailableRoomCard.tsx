import { DoorOpen, Plus } from "lucide-react";
import type { roomData } from "../../types/types";

interface AvailableRoomCardProps {
  room: roomData;
  onBook: () => void;
}

const AvailableRoomCard = ({ room, onBook }: AvailableRoomCardProps) => {
  return (
    <div className="flex items-center justify-between gap-4 rounded-2xl bg-white p-4 shadow-xs border border-gray-200">
      <div className="min-w-0 space-y-1">
        <div className="flex items-center gap-2">
          <DoorOpen className="h-4 w-4 text-[#0058a3] shrink-0" />
          <h3 className="font-bold text-gray-900 truncate">{room.name}</h3>
          <span className="rounded-full bg-gray-100 px-2.5 py-0.5 text-xs font-medium text-gray-600">
            Rum {room.roomNumber} · Vån {room.floor}
          </span>
        </div>
        {room.description && (
          <p className="text-sm text-gray-500 line-clamp-2">
            {room.description}
          </p>
        )}
      </div>

      <button
        type="button"
        onClick={onBook}
        className="inline-flex items-center gap-1.5 shrink-0 px-4 py-2 text-sm font-bold text-white bg-[#0058a3] hover:bg-[#004f93] rounded-full transition shadow-xs"
      >
        <Plus className="h-4 w-4" />
        Boka
      </button>
    </div>
  );
};

export default AvailableRoomCard;