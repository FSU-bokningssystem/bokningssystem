import { useState } from "react";
import { useMutation, useQueryClient } from "@tanstack/react-query";
import { useAuth } from "../context/AuthContext";
import { postToApi } from "../api/postData";
import type { BookingCreateData, BookingData, roomData } from "../types/types";
import LoadingSpinner from "../UI/LoadingSpinner";
import RoomSearchForm, { type RoomSearchPayload } from "../components/Booking/RoomSearchForm";
import AvailableRoomCard from "../components/Room/AvailableRoomCard";
import BookingModal from "../components/Room/BookingModal";

const SearchAvailableRoomsPage = () => {
  const auth = useAuth();
  const queryClient = useQueryClient();
  const houses = auth.activeOrganization?.houses ?? [];

  const [lastSearch, setLastSearch] = useState<RoomSearchPayload | null>(null);
  const [selectedRoom, setSelectedRoom] = useState<roomData | null>(null);

  const searchMutation = useMutation({
    mutationFn: (payload: RoomSearchPayload) =>
      postToApi<roomData[]>("room/available", payload),
  });

  const handleSearch = (payload: RoomSearchPayload) => {
    setLastSearch(payload);
    searchMutation.mutate(payload);
  };

  const handleCreateBooking = async (values: BookingCreateData) => {
    try {
      const newBooking: BookingData = await postToApi("booking", values);
      await queryClient.invalidateQueries({ queryKey: ["bookinglist"] });
      setSelectedRoom(null);
      alert("Bokningen har skapats!");
      auth.bookings.push(newBooking);

      if (lastSearch) {
        searchMutation.mutate(lastSearch);
      }
    } catch (error: any) {
      alert(error.message || "Ett fel uppstod vid skapandet av bokningen.");
    }
  };

  return (
    <div className="max-w-xl space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-gray-900">Sök lediga rum</h1>
        <p className="text-sm text-gray-500">
          Välj hus och datum eller ett exakt tidsintervall för att hitta tillgängliga lokaler
        </p>
      </div>

      <RoomSearchForm
        houses={houses}
        onSearch={handleSearch}
        isLoading={searchMutation.isPending}
      />

      {searchMutation.isPending && <LoadingSpinner />}

      {searchMutation.isError && (
        <p className="text-sm text-red-600">
          Ett fel uppstod: {searchMutation.error.message}
        </p>
      )}

      {searchMutation.data && (
        <div className="space-y-4">
          <h2 className="text-lg font-bold text-gray-900">
            Lediga rum ({searchMutation.data.length})
          </h2>

          {searchMutation.data.length === 0 ? (
            <div className="rounded-2xl bg-white p-6 text-center text-sm text-gray-500 border border-gray-200">
              Inga lediga rum hittades för valt datum/tid.
            </div>
          ) : (
            <div className="grid grid-cols-1 gap-4">
              {searchMutation.data.map((room) => (
                <AvailableRoomCard
                  key={room.id}
                  room={room}
                  onBook={() => setSelectedRoom(room)}
                />
              ))}
            </div>
          )}
        </div>
      )}

      {selectedRoom && lastSearch && (
        <BookingModal
          onClose={() => setSelectedRoom(null)}
          submitData={handleCreateBooking}
          initialHouseId={lastSearch.houseId}
          initialRoomNumber={selectedRoom.roomNumber}
          initialRoomName={selectedRoom.name}
          initialStartTime={lastSearch.startTime}
          initialEndTime={lastSearch.endTime ?? ""}
        />
      )}
    </div>
  );
};

export default SearchAvailableRoomsPage;