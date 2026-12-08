Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701555;
	b=gWxSGTr38ao6uVA8HNH9wFwDeE+zJ4KvThGbY6Yc85qmgtj8OcH5CoVdIwh1V6+3yQdL
	 UAcn5kjHFODmMqzyQJfInSGfqSBctmprVL8zio9YQ91YNGgn5nmt+8t17OADtnVmPIC5q
	 FMmyoMP+3GGsXrJ7Ei5S0NoFbyrwAYlxKXHMPDG9jV0Ati4Dy57DCgxosNuTvUyrFBODA
	 MGsC356Ca617S95yTwvR2v02BAeOvOiCGfHSBunuZ/Rg2e4Ty0pXrTGOVCMSJGNy1VNJs
	 OZEx4vhe/uyA7/45FTVZrBxYUXjMmFWGM6HJrIh9NfAaVGf+IGM5VUhtrocDCyiT5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ZdlYxkipn3PsPzl5aBRgnIQ2sTs+HW+CnNFP5FoVfS4=;
	b=45v/1Mm0EXCQclYCCmQ7Zeu1g60Aai3Ts51QcXy1JTx1llyNaM2aONqjPMGq8xUY7t5H
	 rABooSIn4yMUaHowT8rBWG1/fzeI+KumVropWtmMqiT4+1ZJqRY+XKXD5l+0Cl5Vj9cb5
	 WbTkRvnspckmqeIEz2+4nTZ8o+Fd/360t+OpOqaq55AyPl+ljj3VPp/qnIpFu0OW/Ae7H
	 IB0oXzRKGTBqEUbo1oFR4MXEcnsfmP7t7flPU2N3LfLvvhAlQwHjc+EF09UvjAifLfS6L
	 hUBSaY4iXjrlGdlneWXhwlCdmz9F6rpPNdPoX+yO1PJxZDnyT4Fl4IoGtvJy6Ubob9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Yv2VqFWp;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A20606A335
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 03:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A20606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Yv2VqFWp
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso38486635e9.3
        for <linux-s390@vger.kernel.org>; Mon, 07 Dec 2026 19:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701553; x=1797306353; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZdlYxkipn3PsPzl5aBRgnIQ2sTs+HW+CnNFP5FoVfS4=;
        b=Yv2VqFWpqOlpWmcQ2A0+1WRcbZDiy05VkNJSr8nSkj7HGRheBij0X1b6ea2SGJBPPo
         D1FZkFGPbgHh63nXUz9AfwB73j61XEtW2Jrqlw7qNZajYzxjcyK1YeY3Xzu9f38OrSuN
         06jM14EOLAIChgzcwsHmRb3nDSZ0KxKONCd88=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701553; x=1797306353;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdlYxkipn3PsPzl5aBRgnIQ2sTs+HW+CnNFP5FoVfS4=;
        b=zdUcsc9KC4fOFSR4RBFyYEFXi6whOCOu0b7JLUMDC09W/jAh4XsVhJQl4xdvkOBL2U
         RgBFBH9usrrkvREeScWR6vwt9Ir75UufVrfSvRVn1DI8egYB05IYNDUm27XjRO8tG2rN
         YWusbQ6ChEXmhkFynICWwRhpRZu1uoQHzQDR3VBN6zmV7ubmsdthjipKWUu1OBwhB3yG
         K4xGu6/nQAGuFgZjC9TIWup8OGvIGbQBwr8MiK8LRRMuUBgmai8kP6cvjk8QWNN4u+kP
         +NdXuMpDudC4lvG0xL3Ut0/QioqRWywM1dGhsIlNl8bT2kFjVeFFi6nfK0I8Mm1Vl5YH
         3lJw==
X-Forwarded-Encrypted: i=1; AL+hErGY3C3Sb15NPEYgrgkEb/zRzouSFM/zHeY+L+nf2GhASSatE3xh8N4yjKbfKhAJUVV/fY8yz7KsEN/4@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZMn64UZSdC2KOiZdRsqknDrPaSrTaAinTQiz8hSMzdcwnk+zB
	kWLIVDQX/0oOAjf1harFmhG934xA+pAhQrAk4K5FuZkdmM1ynPn8ux2LSMZDW6Z8bE0=
X-Gm-Gg: AZFdTZfrsnJhpwOGM3ib3waxL1NDxwSnrxGYg8VQ+qTjt3AI0Py2oK8tuZIUhwkaH47
	6VW7FG2ag+gDkQTjaztArCTup2OcQDWPWKbkh0/6l3O6kgplLGckFQy92bz+/5zpJIazbfPgL8w
	nYbH2pCvCLLnlQxLE1KJrEjco2P8/PhlU8OYeGTrctdxT+g53SliFgFLsTGDK/kcpNlocbJyxHR
	45baUDUGvJiFi3H4kn2l2W/G/d/YsckN1DWAQZ8NRGNjLl4DZLJtdnCt7rseZBagQ/Rk00CwF9C
	XDdGqzVwjCUWggIU68HKN98+h23PBq//ayMkWfsfNHrGV7AqEEWiLKniDPNd+Rpc8ehD674zXaM
	dvpbLhn7m7Lxqo6RR+ZZ7yRgCeqXYh5Amu5Izsai8BI6e3CCIYR8IhqOAtunPPRWRr2KLvJ/CwT
	VgdyGN0gtP8MIXuH+sl5J+RJ+l3NyXiat+FoazcXM4O/9DnOWbPodz+Hw8sVmuqnstW19A3AlYQ
	iXszaUKVFKSd1m+1yyNk+ber3yDtzesyuCiGP/NS/cZoIbk0vGaQxrPBI6nOGoSAdc+3zEA/cpj
	jbyAVmSaNFEbKueOP2VuekcJO44oRFvcIkB/Pl5ykk2Z7mmdNxdq4V0YWRaHMoaByAYNtzPpCXh
	tCddyG0jdK3s2P5Mvp05sfzt8MHxhFH7irtrP2KmoDkGwJyqPRohctl0dzy+n40RJzuGRV+AaIh
	QpgSMpK+PBUVzaYZHr9auRNA87QJDSa5jeuzTeSWP6fJ6AMp++XgqCuzBTvqu7
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bbeb8ae760mr226794265e9.22.1796701552691;
        Mon, 07 Dec 2026 19:45:52 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c126fcsm32232635e9.4.2026.12.07.19.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:45:52 -0800 (PST)
Date: Mon, 07 Dec 2026 19:45:41 -0800
Message-ID: <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

VM_SEALED_SYSMAP isn't really a VMA flag, it's an alias for VM_SEALED or
VM_NONE depending on CONFIG_MSEAL_SYSTEM_MAPPINGS. Every caller of
_install_special_mapping() on an architecture which supports sealing
system mappings has to remember to pass it, and it keeps those callers
on the legacy vm_flags_t API.

Let's instead have __install_special_mapping() seal the mapping itself
when mseal_system_mappings() says so. The callers still pass
VM_SEALED_SYSMAP, which no longer changes anything, so the next patch
removes it.

The only special mapping on these architectures which didn't already
pass VM_SEALED_SYSMAP is the x86 uprobe trampoline, which is now sealed
as well. The previous patch makes sure that's safe.

Since this seals all special mappings, the architecture opt-in now
requires that none of them are moved or unmapped.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/userspace-api/mseal.rst | 3 ++-
 init/Kconfig                          | 5 ++---
 mm/vma.c                              | 2 ++
 mm/vma.h                              | 5 +++++
 security/Kconfig                      | 3 ++-
 5 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index c039d782f9f5..060c9829306b 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -133,7 +133,8 @@ Use cases
 
 - System mappings:
   The system mappings are created by the kernel and include vdso, vvar,
-  vvar_vclock, vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+  vvar_vclock, vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
+  uprobe trampolines (x86).
 
   Those system mappings are readonly only or execute only, memory sealing can
   protect them from ever changing to writable or unmapped/remapped as different
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..833b7f6c44ee 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1956,9 +1956,8 @@ config ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	  A 64-bit kernel is required for the memory sealing feature.
 	  No specific hardware features from the CPU are needed.
 
-	  To enable this feature, the architecture needs to update their
-	  special mappings calls to include the sealing flag and confirm
-	  that it doesn't unmap/remap system mappings during the life
+	  To enable this feature, the architecture needs to confirm that it
+	  doesn't unmap/remap any of its special mappings during the life
 	  time of the process. The existence of this flag for an architecture
 	  implies that it does not require the remapping of the system
 	  mappings during process lifetime, so sealing these mappings is safe
diff --git a/mm/vma.c b/mm/vma.c
index da7f3b077007..c72567c5d087 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -3718,6 +3718,8 @@ struct vm_area_struct *__install_special_mapping(
 
 	vma_flags_set_mask(&vma_flags, mm->def_vma_flags);
 	vma_flags_set(&vma_flags, VMA_DONTEXPAND_BIT);
+	if (mseal_system_mappings())
+		vma_flags_set(&vma_flags, VMA_SEALED_BIT);
 	if (pgtable_supports_soft_dirty())
 		vma_flags_set(&vma_flags, VMA_SOFTDIRTY_BIT);
 	vma_flags_clear_mask(&vma_flags, VMA_LOCKED_MASK);
diff --git a/mm/vma.h b/mm/vma.h
index a74143bd2274..f519d13e119b 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,6 +799,11 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+static inline bool mseal_system_mappings(void)
+{
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+}
+
 #if defined(CONFIG_STACK_GROWSUP)
 int expand_upwards(struct vm_area_struct *vma, unsigned long address);
 #endif
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..a773985726a3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -57,7 +57,8 @@ config MSEAL_SYSTEM_MAPPINGS
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
+	  uprobe trampolines (x86).
 
 	  A 64-bit kernel is required for the memory sealing feature.
 	  No specific hardware features from the CPU are needed.
-- 
2.56.1

