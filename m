Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920569;
	b=5FHgLWNhlocPomTlD+iSfZNPZaCkKn97VkzXD875rdin+ZzD4GydncEq9mWPgY4aHj3u
	 lkVCEHIGN4UbVlvqooQYVx1BjM9l2Pmjj9oaX0sGUrOLHlwScqlyPB9vy3sVWGPxeRrVJ
	 hU3Wg2f2CF7U88YijxodgikKeU0oELvZlPe3gStTbyoR+bzF1FMUhbKk/KXDUm2Af2xNU
	 l4m+XZf9+EbEAMPJrnT2fWCI3lcFbZNVKT73SxVRHUT9sP45TdMab3HlV77bxgfmKRYDE
	 b5FoJk9orv4VTfghNx2pbZcYdprpka2G+Hv0fa+1Y38ejYGveK7/fDIRLwTalUMGF/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920569;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/t0qciwSngl4QXCrgoXcwxCrWfMTyoBlVwP6YWs83fU=;
	b=zgGD1XSMdsPtCvWL+1c+a1l3oD3B1WZQ9SOqvhhEVgKjFBqsRVVMjl+n7TvZB8U/ftVw
	 F0cuDVipJb7WYjPgh7qQw8TEXnvPsFSSjLrT1EjJvHWJ00CeINXB1cLxP3utgDV0ytrqA
	 JVlL+O8bNNBFZ9vNO3AMnNnNpqACBZmNjXA8u7EOw3gxE1kl5Y+0sPZxHyAH2uqAu9mNo
	 sBlrw2FT2UO2j2pL2hhw1vLhZMnVDhFXIbIBe6nVnEIg2HpktTBQsMNmj7VAD8t9ndNlf
	 XDlpEOCPBo502YkIaPmKqqVjwUhT40SKPKfBKQlSwcCwdiMBan6YQeBsEMJb/5eaDxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JEIc/oyf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E735F606A31A;
	Thu, 10 Dec 2026 16:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEIc/oyf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DD911F00936;
	Thu, 10 Dec 2026 16:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920568;
	bh=/t0qciwSngl4QXCrgoXcwxCrWfMTyoBlVwP6YWs83fU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JEIc/oyfNjn0/FIglwEYmRY1Ew0d03OlHjVGFg95/zqZk7t+cvYK5NvKXmzxF0T39
	 WotQg1VPonFvHBBc9wAvW8y9Y+iDJnEFTq4bvtxN55wuUXhgUc15oADGBAqn3M/rKU
	 gIQMkK6O6LcsBGbc8ZV+mdwUPwGGox/IZM6bI5oKzlwdLVzoBCXI7FQBsmuiJq+PE1
	 4PoW6UgrsxJYAAu1hLQDqDkwuR8LOC3/cKl5PMRH5BQoZALGZVOl5J4kstapOnJZGc
	 JL5aqjPgxy9gVyMwx/ah8hH2h6clsPtfkDgUNV244dj4bhTNN7FTCNHMPNHcCeNyWC
	 +LchsNituGprA==
Date: Thu, 10 Dec 2026 16:35:46 +0000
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
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <axrTVeU4vOf4hM33@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>

On Wed, Dec 09, 2026 at 07:32:52PM -0500, Chris Down wrote:
> System mapping sealing is currently a build time choice. Hosts which
> want it and hosts which need to move or unmap these mappings therefore
> need separate kernels, which is not ideal. Let's allow the administrator
> to choose at boot time.
>
> v4:
>
> - Drop the warning on unmapping the uprobe trampoline instead of checking
>   whether it's sealed (Oleg, Jiri)
>
> v3:
>
> - Trim the series to the boot parameter (and mandatory infrastructure for
>   that), with the move of MSEAL_SYSTEM_MAPPINGS to mm/Kconfig and the
>   selftest changes to follow separately in order to make it easier to
>   review (Andrew)

Andrew? :) I don't see anything on-list about this, so presumably an off-list
request.

This to me is a key part of the change. This is an mm feature and belongs
to mm, I'd not like to see e.g. this made default-enabled or having the
warning stripped away without mm being aware.

Can we not just have that change be part of this series?

Likely we're not looking to take this until next cycle anyway.

--
Cheers, Lorenzo
