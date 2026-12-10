Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926577;
	b=p7WysfP5tHFl9p/SxUgZouA5scLwBXuEI6N/1LflYxpvWI7xn+DCFZ3rzHxd9U6/WwEf
	 7pUKulMNEQ9tjLypqS6QFM8rmWhnBVZJ4PbqP2UmbEA5P9iPj3EJzpjTlnii3E1+HvOgA
	 7XPxHi7Jop/34VC5JiJTaTp9cUVDKYTQ6+mcOxz1jSzcXQjdI2YiYk0RqIq+TQ4lT9Hwb
	 CVMzxw1c3Gx0w2BGyeK5HPcI/fV9CQedEyo61S7dceO8UeSRv5ek8WTscapkCenAl9s8m
	 U9rJtAa/gsntL2jp8tioHfh48wh7Cvd/UcccDn+/TXZPvgUYu3X03I/Wev1sUwaWKEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926577;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=n0fW9JMrGUEgAw42Wn7bKjf9V51hjfC86Ly9fFWVswc=;
	b=F0yaI/rj9aSSzgnYXTh9nxGlR6tY3JdLFy0NTgjG+Z2oUq8tg+xuNiGWWxAcbyNzt8BX
	 NBMdSAXQ00vK0e6maJFYxIsSz0WKco3pqsSwceGlLkoYg8dKguhAkPaPhMKjbNxyoodrw
	 YHheOba5FAkjwDTP2d9mKeomgrOlJnHGr2dEteC6eW2EvmMFySeWKFwRys0iN3k4oC762
	 QNH57M6hiZPINPDWw1oPIYtPJjDYsJiyz1OqF/Jian6tieGQjBvmO3bvr/QVz36xbktSy
	 QG1vKSpNXloXmWPI4QKj76FXlfZA/Q6v6jxMp+91yykn7v04JAw1fmnvwYpEbvb+W2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byRKf3vM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA30F606A331;
	Thu, 10 Dec 2026 18:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byRKf3vM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5591F0092B;
	Thu, 10 Dec 2026 18:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926577;
	bh=n0fW9JMrGUEgAw42Wn7bKjf9V51hjfC86Ly9fFWVswc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=byRKf3vMSqbmhPUdfqCNIhehBTE59vSfbHkD94HgyQ+9KvXKkvV/IDdAr1q+RefEq
	 5fWfZsPOpK/3wxPTjyfSiR0qrMHFhFVij+E8FEg3Y8s3QGWCg1PffH2pKWs5B3Y7+u
	 Jn4mKkkT0ckalESGzf7T+6t9RQ4g20YA9sx7qfSf9etPZ4Mql5urTOcguJ93LGeYYF
	 30Q+pBvWHwqZh4/+LlCirdvk6KqcxYiItLU7jfv2qPJGUu1d8t9SRFHMp/r2lsCU3/
	 CLvXp5534LB1/f7P42kdT/awA2pUZOTC1j8a87NoSHb7CNt1KnF94RBvXwvxA2FUxc
	 vRWjoFnaqvctg==
Date: Thu, 10 Dec 2026 18:15:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Chris Down <chris@chrisdown.name>, Steven Rostedt <rostedt@goodmis.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Jeff Xu <jeffxu@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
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
Message-ID: <axrr8RUUPC7VEBL6@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
 <axqUSAgGO8BFUKu3@gremlin>
 <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>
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
In-Reply-To: <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>

On Thu, Dec 10, 2026 at 10:01:05AM -0800, Borislav Petkov wrote:
> On Thu, Dec 10, 2026 at 12:01:59PM +0000, Lorenzo Stoakes (ARM) wrote:
> > But to be fair, Chris has been doing review :)
>
> I don't mean Chris only - I'm hoping others will read it too and realize that
> the current situation is simply impossible to keep long-term.

I agree with you wholeheartedly, as somebody who does
disproportionately-more-review-than-most in mm, and who has been burned badly by
the AI slop wave, I'd like to see more of a balance.

But sloppers in general are not going to do that. They're not going to do
anything you want. They just need to be ignored, long-term, it's the only
solution.

'Write-only' developers need to step up though, especially now.

I already dropped my reviewerships because I simply don't have the bandwidth for
this any more, I know many people who've stepped back from review who used to it
more, it's really a time that people need to step up.

The silently relying on the 'usual suspects' to do the work thanklessly is just
not working any more.

--
Cheers, Lorenzo
