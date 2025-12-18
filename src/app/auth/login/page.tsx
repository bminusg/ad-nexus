"use client";

import { useState } from "react";
import { useRouter } from 'next/navigation'
import { createClient } from '@/lib/supabase/component'
import { toast } from "sonner"

import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"

import {
    Item,
    ItemActions,
    ItemContent,
    ItemFooter,
    ItemHeader,
} from "@/components/ui/item"

import {
    Field,
    FieldGroup,
    FieldLabel,
    FieldSet,
} from "@/components/ui/field"

export default function LoginPage() {
    const router = useRouter()
    const supabase = createClient()
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");

  const handleLogin = async (e: React.FormEvent) => {
    e.preventDefault();

    const { error } = await supabase.auth.signInWithPassword({
      email,
      password,
    });

    if (error) {
        toast.error(error.message)
    }

    router.push('/dashboard')
  };

  return (
      <section className="flex w-full h-full flex-col items-center justify-center  gap-6">
          <form onSubmit={handleLogin} className={'min-w-96'}>
              <Item variant="outline" >

                  <ItemHeader className={'text-2xl font-bold'}>Sign in</ItemHeader>

                  <ItemContent>

                      <FieldSet>
                          <FieldGroup>
                              <Field>
                                  <FieldLabel htmlFor="email">E-Mail</FieldLabel>
                                  <Input
                                      id="email"
                                      type="email"
                                      autoComplete={'email'}
                                      placeholder="your@mail.com"
                                      onChange={(e) => setEmail(e.target.value)}
                                  />
                              </Field>
                              <Field>
                                  <FieldLabel htmlFor="password">Password</FieldLabel>
                                  <Input
                                      id="password"
                                      type="password"
                                      autoComplete={'current-password'}
                                      placeholder="••••••••"
                                      onChange={(e) => setPassword(e.target.value)}
                                  />
                              </Field>
                          </FieldGroup>
                      </FieldSet>
                  </ItemContent>
                  <ItemActions />
                  <ItemFooter>
                    <Button type="submit">Sign in</Button>
                  </ItemFooter>

              </Item>
          </form>
      </section>
  );
}
