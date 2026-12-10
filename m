Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904137;
	b=lVDtw618hJX7GXeOS6TOAkwVDiPR97BIfA16RXJ3BUWr6Her5lod7lofa7NFz6gz3vP8
	 2QMHLR7k8+OlStIvlObmXKLEEGAhg8fx/cFPXDuf9nhzIAUAT34sLntSGdJDG7qn1cRTx
	 tZkwb39qZ7jQmmFhT92fWq0bNrJwdw6IAKwfOpjU18arwq/SMq5rER3sW+vSRrvBRWj7V
	 27G/l2ytDVTrmDSmIqoz4u4hnjrjyz4vU6offQDRzGGWn6dnob/bIjGI0U8pqnrWgseYA
	 2Per6YzkKIhtNzaQYmxqYXzVYGtREHqiEdhR6MXKXEvHmV1yPp8/nN2EavrNWEsU0dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904137;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yKfJ5kxTgoU/kzuvw5kLSWt90qFql8urgys3QxrQaKo=;
	b=qsm3NRCwaPX6lEiLyMfLP3/+gQmpQKKYIAOl6/uMcquz7eThp5h9SJQraaNLF0dXulKO
	 9E+6ChVLE15p3rlMYv3NIn/R1zqPJBFCDCAmbI6ZoqnR4AHcBJlU8sce1qtVy5dhVs+1F
	 OKIXS62r4Qj4GDaWgtCETh3q3P/ldPGc9jyCHg1klRMlW06OkNm9/zPsbIYWtwZwA7YQE
	 pg3u+8cQ2+qU55pAb1jPj1z5KrVa9MA0Q7fQn8tS99tl13KPJkx3lR1R8EvwsxNkCyfRb
	 cNRE8cKc5r9D/F73KmgarhMxxMA4d9tZgfvByhq4wdErDixzJFQ8tuOi6Y7YYLTvq1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bm4wUmi9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50A3606A32D;
	Thu, 10 Dec 2026 12:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bm4wUmi9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944481F00A07;
	Thu, 10 Dec 2026 12:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904136;
	bh=yKfJ5kxTgoU/kzuvw5kLSWt90qFql8urgys3QxrQaKo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bm4wUmi93AnvUuvApfDufnYdETDVlgPSMb7wqPT5f3MDBUiWLHovjjwDwatOcsKVw
	 M0BrcTMC8YJ1d3PjLAvUuXN4OOQgJYuuoADcSpFAY4Ez5Mnc4nfLVfOCPQ2vK2COFH
	 MCvqPNqNjrrdwpDIAdGVjNS+U6r0FDL6YfYBu7LnRVI+MxxmCXOBLjzs3cXuwdAs3R
	 CsDi0ptyQGs6MHWay9dyv3ZnIgL9K5KNZ5VJ+6eRSQWBChcxvh1nGoWEwOaIwTR7PL
	 KuzONXqsv5k1vSeSw7AwMhw7mEZGAN0JA9Yhtvafa4i902Igkm2gVwke+QM+a9TLXt
	 kdFuaN5BTD34Q==
Date: Thu, 10 Dec 2026 12:01:59 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>, 
	Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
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
Message-ID: <axqUSAgGO8BFUKu3@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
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
In-Reply-To: <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>

On Thu, Dec 10, 2026 at 12:49:45PM +0100, David Hildenbrand (Arm) wrote:
> On 12/10/26 04:06, Borislav Petkov wrote:
> > On Wed, Dec 09, 2026 at 09:57:10PM -0500, Chris Down wrote:
> >> Anyway I think I've found my first kata, and it mostly involves sitting on
> >> my hands for a week and staying away from the send button :-P
> >
> > Oh, look, someone is sitting on his hands. How about you do some code review?
> >
> > Just find a patchset on lkml - there's no shortage of them.
> >
> > Good code review is the rarest thing to get in the community, the most valued
> > one by maintainers who are drowning in patches and the most unthankful and
> > most important work at the same time.
> >
> > But maintainers appreciate it a lot and reviewers learn a lot while doing so.
> >
> > I wonder why no one wants to do it but they all send patches and constantly
> > ping when the handful of drowning maintainers will review theirs.
> >
> > Now imagine if all submitters would review too...
> >
> > One can dream...
> >
>
> Amen

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

But to be fair, Chris has been doing review :)

He's also been gracious when I've told him to calm it down, and he took my
feedback on this series well.

So I think sitting on hands re: the send button is the behaviour change we
wanted, and please continue the rest Chris, it's appreciated :)

--
Cheers, Lorenzo
