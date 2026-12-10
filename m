Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924165;
	b=Hwe9v3BUMPTQKv1+a8FAm7wjsb/i49zB5fh2Zp+rojbhNcerCDCF1zjrbmfGzKxCCqK1
	 uryHk4p91nxzIR6Fp7cHmOitL7tMmAfKsQXrG1KRLSBSpjlgpdNuEKR+urlSSbANJvu1c
	 DwZZOJvwYp9CKDN9Yoz6SowCwtKhJ8p47HSKjIVOojMTlZuOEVmRlzTGm3GIVFJs1emTQ
	 ihp4XVpXVMFluYx/y6XOQpvUnLAKLjoIQAbiad8it+jRxX5Cgxo+6Qwbqs36lfYqQ2vz/
	 PEet0dppxN2XpVys41fcvni4LmaIcxVoJP9UCf2X3qGyf+DySp7ZLBqGl01oRqiMymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924165;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t+u2KE3AEnKcLCszGMFnXKhcaZdzcWZU8S/DT+uKd0A=;
	b=m5wNNz96ev++JWp+8ClCRsMZJkmYhvSbFYGNwO+ZkMya3NRUH+Ur5lp+0qY8S/IoAc4f
	 GrxjbkkjC7NcxkA6tV0YgSUbQyIj6TaT5gxne6JO+nHIk0N9hzbTlipp4iU95neqxAQO6
	 4t1CzpC6O/V4r1kh8ofN44yu9A7D24WqbHg6xrStAlTDix+GpJr9/x1UERw1zy3BxYk4l
	 ePDZOOoCg360crticqqEtaFnqDqLqVnlnwhpHzSXp4ga3RDt8J1Ez8HLkne1gQXtrA2h+
	 1tQsxvZWU85p5R6LPb8v9BKOWWWbeDoX5KtzZHPJ1JLj2DfPfP+4FHLcQWLxcdUFKWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e96mk1pj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A73606A31A;
	Thu, 10 Dec 2026 17:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e96mk1pj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14A141F0092B;
	Thu, 10 Dec 2026 17:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924164;
	bh=t+u2KE3AEnKcLCszGMFnXKhcaZdzcWZU8S/DT+uKd0A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e96mk1pj4zt5W8v18nY88jX6z5N3QcMhiPf5TF/GSTZQIUudnkcsCuieyXacuEXox
	 LeQNdZ4bExJMM8xQMv80Z6OXSUBcSzB6CML5Z/ayI+eKWBdfNEYieQN8KRt5oY2wIV
	 xJXtRzpGVJYixZB2j4Z4J611I4FVphm3ccjkDg93pXJEIohFAAWdZ6pl/A+D/ZVfqN
	 g9FBKXTCtFsYQvmKo0HFRneyZUaDmrDfx4yPjKNktmglG78XFuKz8cPFt1XzYlktuU
	 kY5U4LI8+8z51M/oWSpaH31f6g+/iZuwzm3REMFmlMJNCuZRdjI5HjR/y+vJ6jyAE3
	 vSyWAQgsS0e9g==
Date: Thu, 10 Dec 2026 17:35:43 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <axrVWOMUjMfyyoLi@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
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
In-Reply-To: <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>

On Wed, Dec 09, 2026 at 07:32:55PM -0500, Chris Down wrote:
> VM_SEALED_SYSMAP isn't really a VMA flag, it's an alias for VM_SEALED or
> VM_NONE depending on CONFIG_MSEAL_SYSTEM_MAPPINGS. Every caller of
> _install_special_mapping() on an architecture which supports sealing
> system mappings has to remember to pass it, and it keeps those callers
> on the legacy vm_flags_t API.

Well, _install_special_mapping() always passes the vm_flags_t parameter,
until I convert that this bit continues to be so.

Maybe worth saying instead that VM_SEALED_SYSMAP uses the legacy flags API
and this patch avoid sthat?

>
> Let's instead have __install_special_mapping() seal the mapping itself
> when mseal_system_mappings() says so. The callers still pass
> VM_SEALED_SYSMAP, which no longer changes anything, so the next patch
> removes it.
>
> The only special mapping on these architectures which didn't already
> pass VM_SEALED_SYSMAP is the x86 uprobe trampoline, which is now sealed
> as well. The previous patch makes sure that's safe.
>
> Since this seals all special mappings, the architecture opt-in now
> requires that none of them are moved or unmapped.
>
> Reviewed-by: Jeff Xu <jeffxu@google.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Much cleaner in general, but there are some structural problems with this, see below

> ---
>  Documentation/userspace-api/mseal.rst | 3 ++-
>  init/Kconfig                          | 5 ++---
>  mm/vma.c                              | 2 ++
>  mm/vma.h                              | 5 +++++
>  security/Kconfig                      | 3 ++-

As noted on the cover letter, let's please not keep this here.

>  5 files changed, 13 insertions(+), 5 deletions(-)
>
> diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
> index c039d782f9f5..060c9829306b 100644
> --- a/Documentation/userspace-api/mseal.rst
> +++ b/Documentation/userspace-api/mseal.rst
> @@ -133,7 +133,8 @@ Use cases
>
>  - System mappings:
>    The system mappings are created by the kernel and include vdso, vvar,
> -  vvar_vclock, vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
> +  vvar_vclock, vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
> +  uprobe trampolines (x86).
>
>    Those system mappings are readonly only or execute only, memory sealing can
>    protect them from ever changing to writable or unmapped/remapped as different
> diff --git a/init/Kconfig b/init/Kconfig
> index c8a7cfa60a6e..833b7f6c44ee 100644
> --- a/init/Kconfig
> +++ b/init/Kconfig
> @@ -1956,9 +1956,8 @@ config ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
>  	  A 64-bit kernel is required for the memory sealing feature.
>  	  No specific hardware features from the CPU are needed.
>
> -	  To enable this feature, the architecture needs to update their
> -	  special mappings calls to include the sealing flag and confirm
> -	  that it doesn't unmap/remap system mappings during the life
> +	  To enable this feature, the architecture needs to confirm that it
> +	  doesn't unmap/remap any of its special mappings during the life

 This isn't true for x86 or s390. And already wasn't:

arch/x86/entry/vdso/vma.c:

static int map_vdso(const struct vdso_image *image, unsigned long addr)
{
	...
	vma = vdso_install_vvar_mapping(mm, addr);
	if (IS_ERR(vma)) {
		ret = PTR_ERR(vma);
		do_munmap(mm, text_start, image->size, NULL);
		goto up_fail;
	}

	vma = _install_special_mapping(mm,
				       VDSO_VCLOCK_PAGES_START(addr),
				       VDSO_NR_VCLOCK_PAGES * PAGE_SIZE,
				       VM_READ|VM_MAYREAD|VM_IO|VM_DONTDUMP|
				       VM_PFNMAP|VM_SEALED_SYSMAP,
				       &vvar_vclock_mapping);

	if (IS_ERR(vma)) {
		ret = PTR_ERR(vma);
		do_munmap(mm, text_start, image->size, NULL);
		do_munmap(mm, addr, VDSO_NR_PAGES * PAGE_SIZE, NULL);
		goto up_fail;
	}
	...
}

s390:

static int map_vdso(unsigned long addr, unsigned long vdso_mapping_len)
{
	...
	vma = _install_special_mapping(mm, vdso_text_start, vdso_text_len,
				       VM_READ|VM_EXEC|VM_SEALED_SYSMAP|
				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
				       &vdso_mapping);
	if (IS_ERR(vma)) {
		do_munmap(mm, vvar_start, PAGE_SIZE, NULL);
		rc = PTR_ERR(vma);
	} ...
	...
}

All the unmaps silently fail.

HOWEVER in practice, the load_elf_binary() -> map_vdso() code path will
SIGSEGV the process right after doing this.

For x86 though,your series changes things, it removes the
!CONFIG_CHECKPOINT_RESTORE conditional, which then makes this reachable
dynamically via map_vdso_once(), and then you do have a problem.

So you need to figure something out for this or reinstate the
!CHECKPOINT_RESTORE requirement.


>  	  time of the process. The existence of this flag for an architecture
>  	  implies that it does not require the remapping of the system
>  	  mappings during process lifetime, so sealing these mappings is safe
> diff --git a/mm/vma.c b/mm/vma.c
> index da7f3b077007..c72567c5d087 100644
> --- a/mm/vma.c
> +++ b/mm/vma.c
> @@ -3718,6 +3718,8 @@ struct vm_area_struct *__install_special_mapping(
>
>  	vma_flags_set_mask(&vma_flags, mm->def_vma_flags);
>  	vma_flags_set(&vma_flags, VMA_DONTEXPAND_BIT);
> +	if (mseal_system_mappings())
> +		vma_flags_set(&vma_flags, VMA_SEALED_BIT);
>  	if (pgtable_supports_soft_dirty())
>  		vma_flags_set(&vma_flags, VMA_SOFTDIRTY_BIT);
>  	vma_flags_clear_mask(&vma_flags, VMA_LOCKED_MASK);
> diff --git a/mm/vma.h b/mm/vma.h
> index 0dacecb7ba27..5107c29e92e8 100644
> --- a/mm/vma.h
> +++ b/mm/vma.h
> @@ -799,6 +799,11 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
>  }
>  #endif
>
> +static inline bool mseal_system_mappings(void)
> +{
> +	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
> +}
> +
>  #if defined(CONFIG_STACK_GROWSUP)
>  int expand_upwards(struct vm_area_struct *vma, unsigned long address);
>  #endif
> diff --git a/security/Kconfig b/security/Kconfig
> index f7bf6cdc6229..a773985726a3 100644
> --- a/security/Kconfig
> +++ b/security/Kconfig
> @@ -57,7 +57,8 @@ config MSEAL_SYSTEM_MAPPINGS
>  	help
>  	  Apply mseal on system mappings.
>  	  The system mappings includes vdso, vvar, vvar_vclock,
> -	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
> +	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
> +	  uprobe trampolines (x86).

As per cover letter, can we just move this to mm/ as part of the series
please?

>
>  	  A 64-bit kernel is required for the memory sealing feature.
>  	  No specific hardware features from the CPU are needed.
> --
> 2.56.1
>

--
Cheers, Lorenzo
