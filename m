Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925736;
	b=kBENCxkTT1r5FUxhSzMLYCtE8rNlgyml5LCe7FTU08kYNpZ7iY2hXfH8l9H4PRVAJQVb
	 vlVD7Jm5lkTQ27fF9VEfM3K3lLGSkG3aKFwVsvJJkyw95z8kUqB79y7nqoLqaiGenIiza
	 uAJy8ODCybRMhaO0OIbjAscDXTKx13cP12vvf7XG10p19dbxlz9YFG1gwKzLDrDjGpMpm
	 GY6GgwS/LQ8vWb3jlXbbNz9Q7mSxoP3d+Eu6uoH/S3JIcLHcE2nL/GrKO9hBU7EcNSFa/
	 tjuNSHHxi0S6Zci7lLRyWmmjMgBvErMcLV7IDnuwq8xAlUuvHRC0mUbLp7/0N7Yhjqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925736;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oMbPH+P3VOt7jx9b3bv2Gfy5MgNMbG5zGzTDsQ76I4Y=;
	b=uPYOIplxZicvj5VADtvJ51OxnToe4ZyZq0ucjTFBNPivLylQ+Lu+Fep27mR9qFTm/+7Y
	 wewALKfPyBuO2Fn3vcRIDmHaADD4a/sx0CMJTWpJAMc3NGLiQYR7oAnyFZU4/aS4RMupo
	 lwG4FsVnSX3gAIHzxrtgQIAr4G0zOa9DAE+46bRgm3/ZG4ZsC29huOggVBn3ty3a0pw5J
	 UL0UMN9bGSuqEqlkad0UP+Sg4Tgs9XRLVjLJwDy0w+QsCzhJzHwefz43Hbhrr53I6YMHO
	 4BOlfUkgmUbSmutn6pfZ4u1reG/QMOXGpVsQ/i5qhANBYoMza11L9syL/Nr1zuRvYbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=ZtN2nbX+;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878DB606A31A;
	Thu, 10 Dec 2026 18:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=ZtN2nbX+
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id DE10D40E0277;
	Thu, 10 Dec 2026 18:02:12 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id eNwFUhqA_iL7; Thu, 10 Dec 2026 18:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796925731; bh=oMbPH+P3VOt7jx9b3bv2Gfy5MgNMbG5zGzTDsQ76I4Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ZtN2nbX+qj6juXMnrKpK6qdVN/IR9AaOXHJHbIoWgUEJazRUIStEqFkle3mCOk5Eh
	 cM5SSL2D74PcVp8FkmC54wuH4cdfkx789a4GdOkZ0YM3HqJ1B93VBuKJCpd7f6KC5D
	 eGk8o+Il9t0rk3+z4uZw+YjeSFcVXdsvLmN7STzN83+EXIdn88Dpe4geZYGAGnhkF5
	 RLtKgLjhx5LcdWromBNCKDWfQY778P0T+E4fH8TOqu+rYLCEsqYpAZncinY2SSeksL
	 NeDB1NcsczgLDRri5SQqGFpCBaZAhXZQzYeN6jPdF9UfM7cYFJ6zPuEBtQTMKAMvU8
	 8kA/u76EeqHM42xmbtwVEM03VSYvLcMvQ2HMrnUnzjBqiNrKXjDhTbHErVwUPvZvK0
	 K/UrxauWKs4x/FMA8extoxrrP1tKZlD6Gn2MzKC7+idMd9FzKQA4v4RJBCC+s7Ihce
	 97QP5RjgdI6NoVHCgqMO8Rg7nSyIdc+mej63Pln3lR5fiypfYCS5rc+uv/9SOzEp5E
	 BlL/+vIBihg9plzglUV1aV3uFWtXcxtVw4bUa46FpBfkFO6gy10wGTDqjez1wPbE3H
	 R1G6GfVkMC+tiHyhH9SrFel+O3IQqzTktr55GieJRUCEX4iNB/OMcI5xtS7AQshRkj
	 HXrWiF6aC8jpEhrVMh1WKod0=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id DC0CD40E01D2;
	Thu, 10 Dec 2026 18:01:08 +0000 (UTC)
Date: Thu, 10 Dec 2026 10:01:05 -0800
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
Message-ID: <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
 <axqUSAgGO8BFUKu3@gremlin>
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
In-Reply-To: <axqUSAgGO8BFUKu3@gremlin>

On Thu, Dec 10, 2026 at 12:01:59PM +0000, Lorenzo Stoakes (ARM) wrote:
> But to be fair, Chris has been doing review :)

I don't mean Chris only - I'm hoping others will read it too and realize that
the current situation is simply impossible to keep long-term.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
