Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029383;
	b=nG66hLY7GGldBxt+PeJwW3RLCydID0pulRS4uQ3leljNdtJ4FyLQSqo5BTZcEIciod63
	 5OvDKi3LMHQlz519lqeKvTtW7Y+StddxISfzllzMwtey4hmonXEGY6fwFLacV89ZEdqoK
	 ibQN3PjsQXrR/Qu51SC01z2biAxjDsh+jZxVwtHqzjztHfc1Z5tHsgUMxyXJcWkkSHS5B
	 g1yDkp4CpO8YNB6faMrxwQ+wvgkj8WxsK7rbCWG29uhyLS0St72Is/v/FjuHYFPqYscz4
	 qqKO0EWlbf7K1WG9Pe4oNTentjTL4gQd8dxW+bbGbwV3QKw/SXdeNTX7hclXEAMD60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029383;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=833i7kQ7517uTZ7AzXSvsXDBnH7OMbCf8+x73crfElg=;
	b=c9BTisc51ANDz+MkrzrYLhHfyiK0+3R5HNaXX6sY0a956rSff+Bb3rdW7zwAWRO60V7W
	 ocuE0E9KEJ1p5p7+XkiHDVQpKNqmeprZO4XOpxGDgm4RFqGZ9m9E7hn+U2e1yOU0C7vx6
	 F+SyQUEtWob1x2e/P06gIyZ1E4zstFrP/C/BzcgK3X67JRXNpIAY0v1mlZSYmUc9D7JiN
	 0zQZd7dTlnUvDpKJZrSwJKV1/fFfT5Wvy++553CZ0wugnsonREpZskndjwewhS+5eaaCL
	 rJZajEhVX2eliT0bY2O1nHZK4LpRNmPYFffJmrcmpsCYZr8qAmdG63TBydWr72JePVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLlqhto8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EC5606A31A;
	Fri, 11 Dec 2026 22:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLlqhto8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635791F01562;
	Fri, 11 Dec 2026 22:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029383;
	bh=833i7kQ7517uTZ7AzXSvsXDBnH7OMbCf8+x73crfElg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SLlqhto8cbOyJl7GeNbHxVRWwVViqfDbWfMc/GO7+6h5eLOMH/YWnev5KkqfmErsJ
	 Ys8uEc7aUhOZ3Z5vZZ5H/mmvdaaPseN9jWTscSOUnLg3Pgj3edrs8iGctNZ2AOjGIp
	 ubt/j7DaZVEziUpnkrVS39c/cMm9T5yeBKomJeROT+oW/jtMsAQVsIEtn3ZstzUiRL
	 R1GpmGcUSwMoMq84OzxzzdlpNxnBeJ3WTEXqGqBnhWOiYIlx97oncFrDeepmypmSVy
	 gHHZMuDEviWT4g2/nKfDWLP33wk3h98z+vqAAniBDcElHP4/WXJXh7FrKuJf75hdpP
	 MZOvYBqe8S/SA==
Date: Fri, 11 Dec 2026 22:49:28 +0000
From: Will Deacon <will@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 3/4] mm/mseal: remove VM_SEALED_SYSMAP
Message-ID: <axx9-G3OGqIwTPWk@willie-the-truck>
References: <cover.1796862702.git.chris@chrisdown.name>
 <a3b06d7b21b13b61fad5d3e36079f4871842e8ed.1796862702.git.chris@chrisdown.name>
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
In-Reply-To: <a3b06d7b21b13b61fad5d3e36079f4871842e8ed.1796862702.git.chris@chrisdown.name>

On Wed, Dec 09, 2026 at 07:32:57PM -0500, Chris Down wrote:
> __install_special_mapping() now seals system mappings itself, so
> passing VM_SEALED_SYSMAP to _install_special_mapping() no longer does
> anything. Let's remove it from the callers, and remove its definition.
> 
> No functional change.
> 
> Reviewed-by: Jeff Xu <jeffxu@google.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  arch/arm64/kernel/vdso.c     | 9 +++------
>  arch/loongarch/kernel/vdso.c | 3 +--
>  arch/riscv/kernel/vdso.c     | 2 +-
>  arch/s390/kernel/vdso.c      | 2 +-
>  arch/x86/entry/vdso/vma.c    | 5 ++---
>  include/linux/mm.h           | 6 ------
>  kernel/events/uprobes.c      | 2 +-
>  lib/vdso/datastore.c         | 2 +-
>  8 files changed, 10 insertions(+), 21 deletions(-)
> 
> diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
> index 50596dab23f9..542adc47cd02 100644
> --- a/arch/arm64/kernel/vdso.c
> +++ b/arch/arm64/kernel/vdso.c
> @@ -127,8 +127,7 @@ static int __setup_additional_pages(enum vdso_abi abi,
>  	mm->context.vdso = (void *)vdso_base;
>  	ret = _install_special_mapping(mm, vdso_base, vdso_text_len,
>  				       VM_READ|VM_EXEC|gp_flags|
> -				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
> -				       VM_SEALED_SYSMAP,
> +				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
>  				       vdso_info[abi].cm);
>  	if (IS_ERR(ret))
>  		goto up_fail;
> @@ -254,8 +253,7 @@ static int aarch32_kuser_helpers_setup(struct mm_struct *mm)
>  	 */
>  	ret = _install_special_mapping(mm, AARCH32_VECTORS_BASE, PAGE_SIZE,
>  				       VM_READ | VM_EXEC |
> -				       VM_MAYREAD | VM_MAYEXEC |
> -				       VM_SEALED_SYSMAP,
> +				       VM_MAYREAD | VM_MAYEXEC,
>  				       &aarch32_vdso_maps[AA32_MAP_VECTORS]);
>  
>  	return PTR_ERR_OR_ZERO(ret);
> @@ -278,8 +276,7 @@ static int aarch32_sigreturn_setup(struct mm_struct *mm)
>  	 */
>  	ret = _install_special_mapping(mm, addr, PAGE_SIZE,
>  				       VM_READ | VM_EXEC | VM_MAYREAD |
> -				       VM_MAYWRITE | VM_MAYEXEC |
> -				       VM_SEALED_SYSMAP,
> +				       VM_MAYWRITE | VM_MAYEXEC,
>  				       &aarch32_vdso_maps[AA32_MAP_SIGPAGE]);
>  	if (IS_ERR(ret))
>  		goto out;

arm64 part is fine, thanks:

Acked-by: Will Deacon <will@kernel.org> # arm64

Will
