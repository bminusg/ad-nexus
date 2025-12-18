export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  graphql_public: {
    Tables: {
      [_ in never]: never
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      graphql: {
        Args: {
          extensions?: Json
          operationName?: string
          query?: string
          variables?: Json
        }
        Returns: Json
      }
    }
    Enums: {
      [_ in never]: never
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
  public: {
    Tables: {
      agencies: {
        Row: {
          avatar_id: string | null
          created_at: string
          description: string | null
          domain: string | null
          id: string
          title: string | null
        }
        Insert: {
          avatar_id?: string | null
          created_at?: string
          description?: string | null
          domain?: string | null
          id?: string
          title?: string | null
        }
        Update: {
          avatar_id?: string | null
          created_at?: string
          description?: string | null
          domain?: string | null
          id?: string
          title?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "agencies_avatar_id_fkey"
            columns: ["avatar_id"]
            isOneToOne: false
            referencedRelation: "avatars"
            referencedColumns: ["id"]
          },
        ]
      }
      assets: {
        Row: {
          agency_id: string | null
          created_at: string
          creative_id: string | null
          feed_id: string | null
          format_id: string | null
          id: string
          label: string | null
          redirect: string | null
          slug: string
          target: Database["public"]["Enums"]["targets"]
          template_id: string | null
          version: number
        }
        Insert: {
          agency_id?: string | null
          created_at?: string
          creative_id?: string | null
          feed_id?: string | null
          format_id?: string | null
          id?: string
          label?: string | null
          redirect?: string | null
          slug: string
          target: Database["public"]["Enums"]["targets"]
          template_id?: string | null
          version?: number
        }
        Update: {
          agency_id?: string | null
          created_at?: string
          creative_id?: string | null
          feed_id?: string | null
          format_id?: string | null
          id?: string
          label?: string | null
          redirect?: string | null
          slug?: string
          target?: Database["public"]["Enums"]["targets"]
          template_id?: string | null
          version?: number
        }
        Relationships: [
          {
            foreignKeyName: "assets_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "assets_creative_id_fkey"
            columns: ["creative_id"]
            isOneToOne: false
            referencedRelation: "creatives"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "assets_feed_id_fkey"
            columns: ["feed_id"]
            isOneToOne: false
            referencedRelation: "feeds"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "assets_format_id_fkey"
            columns: ["format_id"]
            isOneToOne: false
            referencedRelation: "formats"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "assets_template_id_fkey"
            columns: ["template_id"]
            isOneToOne: false
            referencedRelation: "templates"
            referencedColumns: ["id"]
          },
        ]
      }
      avatars: {
        Row: {
          id: string
          landscape: string | null
          portrait: string | null
          square: string | null
        }
        Insert: {
          id?: string
          landscape?: string | null
          portrait?: string | null
          square?: string | null
        }
        Update: {
          id?: string
          landscape?: string | null
          portrait?: string | null
          square?: string | null
        }
        Relationships: []
      }
      brands: {
        Row: {
          agency_id: string | null
          created_at: string
          domain: string | null
          id: string
          industry_id: string | null
          is_public: boolean | null
          title: string | null
        }
        Insert: {
          agency_id?: string | null
          created_at?: string
          domain?: string | null
          id?: string
          industry_id?: string | null
          is_public?: boolean | null
          title?: string | null
        }
        Update: {
          agency_id?: string | null
          created_at?: string
          domain?: string | null
          id?: string
          industry_id?: string | null
          is_public?: boolean | null
          title?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "brands_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "brands_industry_id_fkey"
            columns: ["industry_id"]
            isOneToOne: false
            referencedRelation: "industries"
            referencedColumns: ["id"]
          },
        ]
      }
      campaigns: {
        Row: {
          agency_id: string | null
          brand_id: string | null
          budget: number
          created_at: string
          ended_at: string | null
          id: string
          industry_id: string | null
          slug: string
          started_at: string | null
          title: string
          updated_at: string | null
        }
        Insert: {
          agency_id?: string | null
          brand_id?: string | null
          budget?: number
          created_at?: string
          ended_at?: string | null
          id?: string
          industry_id?: string | null
          slug: string
          started_at?: string | null
          title: string
          updated_at?: string | null
        }
        Update: {
          agency_id?: string | null
          brand_id?: string | null
          budget?: number
          created_at?: string
          ended_at?: string | null
          id?: string
          industry_id?: string | null
          slug?: string
          started_at?: string | null
          title?: string
          updated_at?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "campaigns_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "campaigns_brand_id_fkey"
            columns: ["brand_id"]
            isOneToOne: false
            referencedRelation: "brands"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "campaigns_industry_id_fkey"
            columns: ["industry_id"]
            isOneToOne: false
            referencedRelation: "industries"
            referencedColumns: ["id"]
          },
        ]
      }
      comments: {
        Row: {
          agency_id: string
          content: string | null
          created_at: string
          creative_id: string | null
          id: string
          profile_id: string
        }
        Insert: {
          agency_id: string
          content?: string | null
          created_at?: string
          creative_id?: string | null
          id?: string
          profile_id: string
        }
        Update: {
          agency_id?: string
          content?: string | null
          created_at?: string
          creative_id?: string | null
          id?: string
          profile_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "comments_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "comments_creative_id_fkey"
            columns: ["creative_id"]
            isOneToOne: false
            referencedRelation: "creatives"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "comments_profile_id_fkey"
            columns: ["profile_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      creatives: {
        Row: {
          agency_id: string | null
          assignee_id: string | null
          campaign_id: string | null
          created_at: string
          devices: Database["public"]["Enums"]["device"][]
          format_id: string
          id: string
          slug: string
          state: Database["public"]["Enums"]["states"]
          updated_at: string | null
          version: number
        }
        Insert: {
          agency_id?: string | null
          assignee_id?: string | null
          campaign_id?: string | null
          created_at?: string
          devices?: Database["public"]["Enums"]["device"][]
          format_id: string
          id?: string
          slug: string
          state?: Database["public"]["Enums"]["states"]
          updated_at?: string | null
          version?: number
        }
        Update: {
          agency_id?: string | null
          assignee_id?: string | null
          campaign_id?: string | null
          created_at?: string
          devices?: Database["public"]["Enums"]["device"][]
          format_id?: string
          id?: string
          slug?: string
          state?: Database["public"]["Enums"]["states"]
          updated_at?: string | null
          version?: number
        }
        Relationships: [
          {
            foreignKeyName: "creatives_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "creatives_assignee_id_fkey"
            columns: ["assignee_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "creatives_campaign_id_fkey"
            columns: ["campaign_id"]
            isOneToOne: false
            referencedRelation: "campaigns"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "creatives_format_id_fkey"
            columns: ["format_id"]
            isOneToOne: false
            referencedRelation: "formats"
            referencedColumns: ["id"]
          },
        ]
      }
      feeds: {
        Row: {
          agency_id: string | null
          created_at: string
          data: Json
          description: string | null
          id: string
          title: string | null
          version: number
        }
        Insert: {
          agency_id?: string | null
          created_at?: string
          data?: Json
          description?: string | null
          id?: string
          title?: string | null
          version?: number
        }
        Update: {
          agency_id?: string | null
          created_at?: string
          data?: Json
          description?: string | null
          id?: string
          title?: string | null
          version?: number
        }
        Relationships: [
          {
            foreignKeyName: "feeds_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
        ]
      }
      formats: {
        Row: {
          agency_id: string | null
          created_at: string
          devices: Database["public"]["Enums"]["device"][] | null
          id: string
          publisher_id: string | null
          size_id: string | null
          slug: string | null
          title: string
          type: Database["public"]["Enums"]["ad_format_types"] | null
          updated_at: string | null
        }
        Insert: {
          agency_id?: string | null
          created_at?: string
          devices?: Database["public"]["Enums"]["device"][] | null
          id?: string
          publisher_id?: string | null
          size_id?: string | null
          slug?: string | null
          title?: string
          type?: Database["public"]["Enums"]["ad_format_types"] | null
          updated_at?: string | null
        }
        Update: {
          agency_id?: string | null
          created_at?: string
          devices?: Database["public"]["Enums"]["device"][] | null
          id?: string
          publisher_id?: string | null
          size_id?: string | null
          slug?: string | null
          title?: string
          type?: Database["public"]["Enums"]["ad_format_types"] | null
          updated_at?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "formats_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "formats_publisher_id_fkey"
            columns: ["publisher_id"]
            isOneToOne: false
            referencedRelation: "publishers"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "formats_size_id_fkey"
            columns: ["size_id"]
            isOneToOne: false
            referencedRelation: "sizes"
            referencedColumns: ["id"]
          },
        ]
      }
      industries: {
        Row: {
          agency_id: string | null
          icon: string | null
          id: string
          is_public: boolean
          title: string
        }
        Insert: {
          agency_id?: string | null
          icon?: string | null
          id?: string
          is_public?: boolean
          title: string
        }
        Update: {
          agency_id?: string | null
          icon?: string | null
          id?: string
          is_public?: boolean
          title?: string
        }
        Relationships: [
          {
            foreignKeyName: "industries_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
        ]
      }
      logs: {
        Row: {
          agency_id: string | null
          campaign_id: string | null
          created_at: string
          creative_id: string | null
          entity_ressource: Database["public"]["Enums"]["resources"]
          entity_type: Database["public"]["Enums"]["methods"] | null
          id: string
          profile_id: string
        }
        Insert: {
          agency_id?: string | null
          campaign_id?: string | null
          created_at?: string
          creative_id?: string | null
          entity_ressource: Database["public"]["Enums"]["resources"]
          entity_type?: Database["public"]["Enums"]["methods"] | null
          id?: string
          profile_id: string
        }
        Update: {
          agency_id?: string | null
          campaign_id?: string | null
          created_at?: string
          creative_id?: string | null
          entity_ressource?: Database["public"]["Enums"]["resources"]
          entity_type?: Database["public"]["Enums"]["methods"] | null
          id?: string
          profile_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "logs_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "logs_campaign_id_fkey"
            columns: ["campaign_id"]
            isOneToOne: false
            referencedRelation: "campaigns"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "logs_creative_id_fkey"
            columns: ["creative_id"]
            isOneToOne: false
            referencedRelation: "creatives"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "logs_profile_id_fkey"
            columns: ["profile_id"]
            isOneToOne: false
            referencedRelation: "profiles"
            referencedColumns: ["id"]
          },
        ]
      }
      permissions: {
        Row: {
          can_create: boolean | null
          can_delete: boolean | null
          can_read: boolean | null
          can_update: boolean | null
          created_at: string
          description: string | null
          id: string
          resource: Database["public"]["Enums"]["resources"] | null
          resource_id: string | null
        }
        Insert: {
          can_create?: boolean | null
          can_delete?: boolean | null
          can_read?: boolean | null
          can_update?: boolean | null
          created_at?: string
          description?: string | null
          id?: string
          resource?: Database["public"]["Enums"]["resources"] | null
          resource_id?: string | null
        }
        Update: {
          can_create?: boolean | null
          can_delete?: boolean | null
          can_read?: boolean | null
          can_update?: boolean | null
          created_at?: string
          description?: string | null
          id?: string
          resource?: Database["public"]["Enums"]["resources"] | null
          resource_id?: string | null
        }
        Relationships: []
      }
      profiles: {
        Row: {
          agency_id: string | null
          auth_id: string | null
          avatar_id: string | null
          brand_id: string | null
          family_name: string | null
          first_name: string | null
          id: string
          role_id: string | null
          updated_at: string | null
        }
        Insert: {
          agency_id?: string | null
          auth_id?: string | null
          avatar_id?: string | null
          brand_id?: string | null
          family_name?: string | null
          first_name?: string | null
          id?: string
          role_id?: string | null
          updated_at?: string | null
        }
        Update: {
          agency_id?: string | null
          auth_id?: string | null
          avatar_id?: string | null
          brand_id?: string | null
          family_name?: string | null
          first_name?: string | null
          id?: string
          role_id?: string | null
          updated_at?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "profiles_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "profiles_avatar_id_fkey"
            columns: ["avatar_id"]
            isOneToOne: false
            referencedRelation: "avatars"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "profiles_brand_id_fkey"
            columns: ["brand_id"]
            isOneToOne: false
            referencedRelation: "brands"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "profiles_role_id_fkey"
            columns: ["role_id"]
            isOneToOne: false
            referencedRelation: "roles"
            referencedColumns: ["id"]
          },
        ]
      }
      publishers: {
        Row: {
          agency_id: string | null
          created_at: string
          id: string
          slug: string
          title: string
          url: string | null
        }
        Insert: {
          agency_id?: string | null
          created_at?: string
          id?: string
          slug?: string
          title?: string
          url?: string | null
        }
        Update: {
          agency_id?: string | null
          created_at?: string
          id?: string
          slug?: string
          title?: string
          url?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "publishers_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
        ]
      }
      roles: {
        Row: {
          created_at: string
          id: string
          permission_id: string | null
          slug: string | null
          title: string | null
        }
        Insert: {
          created_at?: string
          id?: string
          permission_id?: string | null
          slug?: string | null
          title?: string | null
        }
        Update: {
          created_at?: string
          id?: string
          permission_id?: string | null
          slug?: string | null
          title?: string | null
        }
        Relationships: [
          {
            foreignKeyName: "roles_permission_id_fkey"
            columns: ["permission_id"]
            isOneToOne: false
            referencedRelation: "permissions"
            referencedColumns: ["id"]
          },
        ]
      }
      sizes: {
        Row: {
          created_at: string
          height: number
          id: string
          unit: Database["public"]["Enums"]["unitTypes"]
          updated_at: string
          width: number
        }
        Insert: {
          created_at?: string
          height: number
          id?: string
          unit?: Database["public"]["Enums"]["unitTypes"]
          updated_at?: string
          width: number
        }
        Update: {
          created_at?: string
          height?: number
          id?: string
          unit?: Database["public"]["Enums"]["unitTypes"]
          updated_at?: string
          width?: number
        }
        Relationships: []
      }
      templates: {
        Row: {
          agency_id: string | null
          created_at: string
          description: string | null
          format_id: string
          handlebars: string | null
          id: string
          schema: Json | null
          title: string
        }
        Insert: {
          agency_id?: string | null
          created_at?: string
          description?: string | null
          format_id: string
          handlebars?: string | null
          id?: string
          schema?: Json | null
          title: string
        }
        Update: {
          agency_id?: string | null
          created_at?: string
          description?: string | null
          format_id?: string
          handlebars?: string | null
          id?: string
          schema?: Json | null
          title?: string
        }
        Relationships: [
          {
            foreignKeyName: "templates_agency_id_fkey"
            columns: ["agency_id"]
            isOneToOne: false
            referencedRelation: "agencies"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "templates_format_id_fkey"
            columns: ["format_id"]
            isOneToOne: false
            referencedRelation: "formats"
            referencedColumns: ["id"]
          },
        ]
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      [_ in never]: never
    }
    Enums: {
      ad_format_types:
        | "Rich Media"
        | "Video"
        | "Native"
        | "Paid Search"
        | "Display"
        | "High Impact"
        | "Social Media"
        | "Email"
      device: "desktop" | "tablet" | "phone"
      methods: "CREATE" | "DELETE" | "UPDATE"
      resources:
        | "campaigns"
        | "reportings"
        | "creatives"
        | "tasks"
        | "agencies"
        | "publishers"
      states: "OPEN" | "READY" | "PRODUCTION" | "REVIEW" | "APPROVED"
      targets:
        | "bb"
        | "sitebarLeft"
        | "mrec"
        | "sb"
        | "hpa"
        | "bboost"
        | "sitebar"
        | "hia"
        | "sitebar-left"
      unitTypes: "px" | "%"
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] &
        DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] &
        DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R
      }
      ? R
      : never
    : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I
      }
      ? I
      : never
    : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U
      }
      ? U
      : never
    : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never = never,
> = DefaultSchemaEnumNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never = never,
> = PublicCompositeTypeNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never

export const Constants = {
  graphql_public: {
    Enums: {},
  },
  public: {
    Enums: {
      ad_format_types: [
        "Rich Media",
        "Video",
        "Native",
        "Paid Search",
        "Display",
        "High Impact",
        "Social Media",
        "Email",
      ],
      device: ["desktop", "tablet", "phone"],
      methods: ["CREATE", "DELETE", "UPDATE"],
      resources: [
        "campaigns",
        "reportings",
        "creatives",
        "tasks",
        "agencies",
        "publishers",
      ],
      states: ["OPEN", "READY", "PRODUCTION", "REVIEW", "APPROVED"],
      targets: [
        "bb",
        "sitebarLeft",
        "mrec",
        "sb",
        "hpa",
        "bboost",
        "sitebar",
        "hia",
        "sitebar-left",
      ],
      unitTypes: ["px", "%"],
    },
  },
} as const

