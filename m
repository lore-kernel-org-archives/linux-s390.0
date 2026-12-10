Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926437;
	b=JEtDp3XUscJ0YZrINbSHCLG/xEoviTqr+4tkRL1z/nC82j5koi0N6lpO4nbZ316kQE3E
	 psM2+YiPX8gtnwak+P1mrLLzU9KEg5tKdxgqEOs36NT7ydwArKi8DxBpi4CpqSOSMQ+cR
	 jJntFWVbZw4RUc1Mey9laLkQ0T3vUTQ46T/XCHBO2OczOtArtdyuUPLYSl238sN2cE0li
	 tp2jpr1fHrY3a6fgwMpthAlWp5qrgplklp02y5Vci8Zr1tn0Ar228Zs57TOAv4lHDIavN
	 i0+FBpRlLhS0Qd5sIZ8wx9ZaAOdSu/2WenkgmmaWP92trLyaiGCsp2ACXMmKSni7Veg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926437;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m6u8H6nh+opL6nBHXh9tWVHn+2mYo9mANQ6CTiekCw4=;
	b=qwCJTAaYb06/qO4IAdPYWqRZ9ZJZwD7adllteGcxYAeoeEEcMFlbA0CfC9w6Jqz8Jq9M
	 UopA2ncfo7IHkGIqYYbH/adIw/WHd547p036+RvHo+72ua/b7S5YglMle5gnX4qLfg82t
	 eagnpswmlr5Wo6KfqaOcIbOMpGC+EBjvtbEk8w/QbPAjBG5OrUnMYK5emgIGl1ap/D7Ys
	 FOEVa67zVyF3gXd2KUQuNYybQVVwzY8RW1ix1yw0AgsqkVMs92a6GzxI7X+nDwRQ3ktlo
	 FlaB589i7a8ObDKPx5WxU/A8rKsYhpIkW3BUSW6MY27VAXb52DslXU1VkdsD4OjngsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdsOgQVg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F11F606A330;
	Thu, 10 Dec 2026 18:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdsOgQVg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A32E91F0092B;
	Thu, 10 Dec 2026 18:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926436;
	bh=m6u8H6nh+opL6nBHXh9tWVHn+2mYo9mANQ6CTiekCw4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GdsOgQVgPTAFqRHsAsHgawVQG6ZC/nna5F+LvcknSfm36X9b9xr/nk/j/e9FchTfZ
	 NAiNxxMzPRQ1ja7gXE490ZX5XDYCf1owveZKNvyihKK0J8e3wU9T8HvZRSveaS/F/E
	 gVw2ECBhvjcRC9YXXAMB5DDjiDWHSGQ+lrCbcybD7FiYVQWxhvA5YgyUntYl6mgUnj
	 OL7qbA+jun5mVfraB13sh0q5uryY37ElBXndmyIVWr7x3bbQvSUkh+KSQKYxFFrjKi
	 hmS/8oHZgBcct3se6J/74j0bK6Y6D4A8TpQT5FizeFs9hUUrT6+VDpiyeDQKdZfetJ
	 u4n2rvK14gKtw==
Date: Thu, 10 Dec 2026 18:13:37 +0000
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
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <axrjE_5ZiEKI-twA@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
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
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>

On Wed, Dec 09, 2026 at 07:32:59PM -0500, Chris Down wrote:
> CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
> as the vDSO, when they are created. These are read-only or execute-only
> mappings which every process trusts, so sealing them means that a memory
> corruption bug which can pass a bad pointer to mprotect(), mremap() or
> munmap() can't be used to make them writable, or to move or replace
> them.
>
> However, sealing can only be chosen at build time, and it breaks
> software which moves or modifies these mappings. This is not ideal,
> since hosts which want sealing and hosts which run such software then
> can't share a kernel.
>
> For example, at Meta, we build sealing into the kernel for our VM hosts,
> and we'd like it on as much of the rest of the fleet as possible. The
> problem is that the rest of the fleet also runs things which it breaks.
> As one example among many, Reverie (which our deterministic execution
> tool, Hermit, is built on) patches the vDSO of the processes it traces
> by injecting an mprotect() [0]. So right now the hosts which want
> sealing need their own kernel image, and this option is one of the
> things which forces that.
>
> So, to improve this, let's add no_mseal_sys_mappings. That way one
> kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=y, keep sealing on
> by default, and turn it off only on the hosts which need it. Kernels
> built without the option are unchanged.
>
> Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
> no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
> default and already documents that it breaks CRIU, so let's drop the
> dependency. For the same reason, the documentation no longer needs to
> say that it can't be enabled universally.
>
> Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html [0]
> Reviewed-by: Jeff Xu <jeffxu@google.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
>  Documentation/userspace-api/mseal.rst           |  9 +++++----
>  mm/mseal.c                                      | 12 ++++++++++++
>  mm/vma.h                                        |  5 ++++-
>  security/Kconfig                                | 12 ++++++++----
>  5 files changed, 36 insertions(+), 9 deletions(-)
>
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index 62868c746143..95f6a2eaa840 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -4606,6 +4606,13 @@ Kernel parameters
>
>  	nomodule	Disable module load
>
> +	no_mseal_sys_mappings
> +			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
> +			seal system mappings such as the vDSO. Sealing them
> +			breaks software which moves, unmaps or modifies them,
> +			such as CHECKPOINT_RESTORE (CRIU), UML, gVisor and rr.
> +			See Documentation/userspace-api/mseal.rst.
> +
>  	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
>  			shutdown the other cpus.  Instead use the REBOOT_VECTOR
>  			irq.
> diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
> index 060c9829306b..0efdc5469085 100644
> --- a/Documentation/userspace-api/mseal.rst
> +++ b/Documentation/userspace-api/mseal.rst
> @@ -143,12 +143,13 @@ Use cases
>
>    If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
>    the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
> -  architecture.
> +  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
> +  turns this off.
>
>    WARNING: This feature breaks programs which rely on relocating
> -  or unmapping system mappings. Known broken software at the time
> -  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
> -  this config can't be enabled universally.
> +  or unmapping system mappings. Software known to break with it
> +  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
> +  and rr.
>
>  When not to use mseal
>  =====================
> diff --git a/mm/mseal.c b/mm/mseal.c
> index 7a8ac66dc215..271b44e628c5 100644
> --- a/mm/mseal.c
> +++ b/mm/mseal.c
> @@ -7,6 +7,7 @@
>   *  Author: Jeff Xu <jeffxu@chromium.org>
>   */
>
> +#include <linux/init.h>
>  #include <linux/mempolicy.h>
>  #include <linux/minmax.h>
>  #include <linux/mman.h>
> @@ -16,6 +17,17 @@
>  #include <linux/sched.h>
>  #include "internal.h"
>
> +#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
> +bool mseal_system_mappings_disabled __ro_after_init;
> +
> +static int __init early_no_mseal_sys_mappings(char *buf)
> +{
> +	mseal_system_mappings_disabled = true;
> +	return 0;
> +}
> +early_param("no_mseal_sys_mappings", early_no_mseal_sys_mappings);
> +#endif
> +
>  static bool range_contains_unmapped(unsigned long start, unsigned long end)
>  {
>  	VMA_ITERATOR(vmi, current->mm, start);
> diff --git a/mm/vma.h b/mm/vma.h
> index 5107c29e92e8..bcd7fa5e2b21 100644
> --- a/mm/vma.h
> +++ b/mm/vma.h
> @@ -799,9 +799,12 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
>  }
>  #endif
>
> +extern bool mseal_system_mappings_disabled;
> +
>  static inline bool mseal_system_mappings(void)
>  {
> -	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
> +	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS) &&
> +	       !mseal_system_mappings_disabled;
>  }
>
>  #if defined(CONFIG_STACK_GROWSUP)
> diff --git a/security/Kconfig b/security/Kconfig
> index a773985726a3..3af1b94665fb 100644
> --- a/security/Kconfig
> +++ b/security/Kconfig
> @@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
>  	bool "mseal system mappings"
>  	depends on 64BIT
>  	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
> -	depends on !CHECKPOINT_RESTORE

As noted on 2/4, if you do this you break x86 if this feature is enabled.

It's because of our friend the prctl()

prctl_map_vdso()
  -> map_vdso_once()
    -> map_vdso()
      -> < _install_special_mapping() fails >

Which is gated on CONFIG_CHECKPOINT_RESTORE:

#ifdef CONFIG_CHECKPOINT_RESTORE
static long prctl_map_vdso(const struct vdso_image *image, unsigned long addr)
{
	int ret;

	ret = map_vdso_once(image, addr);
	if (ret)
		return ret;

	return (long)image->size;
}
#endif

It's one thing breaking the assumptions of userland software (which already
makes the feature dubious as a whole), but this makes kernel code
do-the-wrong-thing.

Obviously the unconditional munmap is already kind of problematic anyway :(

So can we retain it, please :)

Also there's another issue - allmodconfig and allyesconfig would enable this and
break userspace unexpectedly for people, so without the !CHECKPOINT_RESTORE
dependency you'd need a !COMPILE_TEST to fix that.

But you really do need to reinstate !CHECKPOINT_RESTORE + those configs set
CHECKPOINT_RESTORE=y anyway so you avoid it there.

You might want to also set !COMPILE_TEST to be explicit about this, though.

>  	help
>  	  Apply mseal on system mappings.
>  	  The system mappings includes vdso, vvar, vvar_vclock,
> @@ -64,13 +63,18 @@ config MSEAL_SYSTEM_MAPPINGS
>  	  No specific hardware features from the CPU are needed.
>
>  	  WARNING: This feature breaks programs which rely on relocating
> -	  or unmapping system mappings. Known broken software at the time
> -	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
> -	  this config can't be enabled universally.
> +	  or unmapping system mappings. Software known to break with it
> +	  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
> +	  and rr.
> +
> +	  With this configuration option set, the feature can be disabled
> +	  with the no_mseal_sys_mappings boot parameter.
>
>  	  For complete descriptions of memory sealing, please see
>  	  Documentation/userspace-api/mseal.rst
>
> +	  If unsure, say N.
> +
>  config SECURITY
>  	bool "Enable different security models"
>  	depends on SYSFS
> --
> 2.56.1
>

--
Cheers, Lorenzo
