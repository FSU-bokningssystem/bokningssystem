import { useAuth } from "../context/AuthContext";

// Får inloggad användare hantera (skapa, redigera, ta bort) lokaler i huset?
// Systemadmin, husägare eller OWNER/ADMIN i husets organisation.
// Detta styr bara vad som visas. Det riktiga skyddet ligger i backend.
export const useCanManageHouse = (houseId: number | null | undefined) => {
    const { currentUser, userRole, activeOrganization, userOrganizations } =
        useAuth();

    if (!currentUser || houseId == null) return false;

    // Systemadmin (backend jämför utan hänsyn till versaler)
    if (userRole?.toUpperCase() === "ADMIN") return true;

    // Övriga regler gäller bara hus i den aktiva organisationen
    const house = activeOrganization?.houses.find(h => h.id === houseId);
    if (!house) return false;

    // Husägare
    if (house.owners.some(o => o.id === currentUser.id)) return true;

    // OWNER/ADMIN i organisationen
    const orgRole = userOrganizations.find(
        o => o.id === activeOrganization?.id,
    )?.memberRole;
    return orgRole === "OWNER" || orgRole === "ADMIN";
};
