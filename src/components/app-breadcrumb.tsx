"use client"

import {useRouter} from "next/navigation";
import {supabase} from "@/lib/supabase/client";
import {Button} from "@/components/ui/button";
import { toast } from "sonner"

export const AppBreadcrumb = () => {
    const router = useRouter()

    async function clickToLogout() {
        const { error } = await supabase.auth.signOut()

        if (error) {
            toast.error(error.message)
            return
        }

        router.push('/auth/login')
    }


    return (
    <section className="flex justify-between mb-4">
      <nav aria-label="breadcrumb">
        <ul>
          <li></li>
        </ul>
      </nav>

    <Button variant="outline" onClick={clickToLogout}>Logout</Button>


    </section>
    );
};
