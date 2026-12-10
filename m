Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933499;
	b=j+GwtYho6uzQ3InZ47yc5/D4aOZJLaHYk+u5BDRhF/2TqT3EUX0f5uPTsxedxEIP8MPk
	 UnIrz33DgtqBEWvuskrDXoFSVVYEY5FSdVQtwuaZIAPzRtLycOFQwRsNno9PVxG+VQcx9
	 UhBHI04wD3Y655dURpAb1P3u/hvYPnI+tPM2k5r0zYQ50wXsGFgJTg8o4bXz+/nYXQKu1
	 nsdL32ibvawbHL9eVGX2k4JVNkrOeQ1D/1A9nXEjfPPjm+xi8pg2zobQNeUHsG1jcq+Yr
	 QjiaIXH2ScZ3eI7Mfzx8dI4dF3swDiI6MvdRB21rVgBjfYSg4MB3mvHU2LS+1qnYGpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933499;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0MNW1PTU3eu6HqJtprI/qdJcK/i7M+HEgkV+FonGUG0=;
	b=JFEP1BqEc1Z+OjFhaGe0vyQ0XUCff4xJXKNYWc6CKFTdUh0lMSJN0WZkpPTw+KfI5ziz
	 cyGtJNFIzm0Nxsewy7bs6//GuziOsCDXnjxISMLIeBZ0gxUMfZqFDr6rt03o8Kb9Q/htD
	 u0PRwFh0UCliTdU4ifcSNDv2wbGNhVdmJPBLQfLzhk8iRrmq7vl2mYBkywM/hMhmVIe/1
	 koMyrhbdQ1dFEfY23Faxq20XJCnYFBMJsnS4ZjxTEJWgn+/WIB2koD2GHeDQpSYi5wJKy
	 1yZNcdVWNa1d4iWhEl/S996H3ou2YYrJKzhzvxjqg5KnQDQWjEpC08iqRGnvGGn0JcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bcNPE8vp;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EDE606A336;
	Thu, 10 Dec 2026 20:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47EDE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bcNPE8vp
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 01CBF40E01D2;
	Thu, 10 Dec 2026 20:11:36 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id L_n5KtkxoBVA; Thu, 10 Dec 2026 20:11:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796933494; bh=0MNW1PTU3eu6HqJtprI/qdJcK/i7M+HEgkV+FonGUG0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bcNPE8vprUqicvlU4qsAOzHfxFplXJTRb/GBe4dA4AzYmqP8oRrBxxUy+448OKr1B
	 ZCer9qUFiQffC7hKeNEnC9++3fk8vABuwR3McZGBj5pg+NXQsKj4CAo1dmAN2nL1Rb
	 IxfignI6drmuq/x0850hnjEKJw+6/xszU9iQg+F+jlkWA8FZYjQqHNGn2eUIDveeuJ
	 GubxeqBgKR+VtitfDwX+KBhRnUbgZInSyjR2qGP/EWc9tTggISamfkaduhNp6n8UIM
	 REXRVYn/hB7hNA1yHnZ57J3UyDDqkTfsAA0WRJxsOzCjshN2Mq+h1JgJ/JGCHUcl4l
	 oqVMLXxLiGYbR1rWHWCede2Q3OUXDKOcxi7kYq1mmILWB0Amr3mJZqoq4AVguTvVJ0
	 5nX/ms9PUWrKA5dMMi52gqa7rYdP/odbAtvWtCTtjnlCuT6yicVyAzkwuw1TAWACS3
	 kETOQR3TvKci6RwLx3Hz9tz/ts4UwSCWTpDMjxzmOmO0tCdFZETiIS6VYucuZT4PIO
	 2zvJKO2zxVwddkobwDQHGv2QP7cZ0iosP7R2Yt+GwM2Nja2I/+J9jyGT287kHlrJ17
	 uKamPCbu+8BL0dTSUYCO4TGHQEDvVGmQNPTBZIXUN/lQTyoL9WdtJ9r4+4rbHnSKFx
	 IYb/10AZQNcwQOUWgZt4J2KI=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id E2D2F40E0222;
	Thu, 10 Dec 2026 20:10:31 +0000 (UTC)
Date: Thu, 10 Dec 2026 12:10:28 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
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
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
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
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261210201028.GBaxsHNNvTzeM9EWoP@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
 <axqUSAgGO8BFUKu3@gremlin>
 <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>
 <axrr8RUUPC7VEBL6@gremlin>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axrr8RUUPC7VEBL6@gremlin>

On Thu, Dec 10, 2026 at 06:15:55PM +0000, Lorenzo Stoakes (ARM) wrote:
> I agree with you wholeheartedly, as somebody who does
> disproportionately-more-review-than-most in mm, and who has been burned badly by
> the AI slop wave, I'd like to see more of a balance.

Agreed 100%.
 
> But sloppers in general are not going to do that. They're not going to do
> anything you want. They just need to be ignored, long-term, it's the only
> solution.

Yap, doing it already. IDGF if someone is pinging. People need to understand
that this cannot work this way.

> 'Write-only' developers need to step up though, especially now.

Absolutely.

> I already dropped my reviewerships because I simply don't have the bandwidth for
> this any more,

Yes, otherwise burnout. And no money or fame in the world is worth a burnout.

> I know many people who've stepped back from review who used to it
> more, it's really a time that people need to step up.
> 
> The silently relying on the 'usual suspects' to do the work thanklessly is just
> not working any more.

The networking people are doing something like a scoring system: whoever does
review, gets her patches reviewed first. I really like that approach. I am
trying it in a poorman's way, on a piece of paper.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
