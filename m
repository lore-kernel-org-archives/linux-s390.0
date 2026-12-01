Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138463;
	b=IjWykXpIfXvVP+G+x75G3oKnfa4SSYeimghhQL3dCdx0n9uY9V1rwGEMX5aLyOdk0WY1
	 HXpWl9SHdmewZ6yBXwzENPmHOTkMVD5FPbr4IOrk4nI5hBXmLbJfo7BYbl4CEAG/LUWFk
	 W0TeVSEWOtM/m8iIxRFfUZlZyovIWY+jR1q8gedADLsSLFtiJ9I3kJbTlJ2+blbxZSycg
	 BixAzIBLe9JsJEsceqF3T6MKkToWYECIfcypz/rWOeXVrWYU8bcbvlbQ19fnWS34OADIQ
	 GC6M3OMKVmgA/B4GfgxuLa8pH6IXLYHTBbyO/y/vjDEwjE7E3L0wkaH3NVecGXciyRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138463;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=majpTt+IcV65Kn3ekh/MFsNmwr21KjrB/iiqft6T8LE=;
	b=U0fWsfKtX6XUHGfaHv9uzA6bbxdGFkvQcmABIjUKvjBjGmvo6ORTLf9xQUURPQ6fEZBj
	 KCcK2l3Q7NaCjB11ks0xhVvn9UrZgyu1NCzrsQurHvN1qdrkICzvIPmI/sve/HHtAeVTJ
	 OeAWq6R3Wlnv4CoxMfIpCEqU5xG/KVRjUDdregfdOJXNhNzjvKom38qIkNM8LHayN2reb
	 gXjr13AW2A7b3D1mSxHYaSbeW0tVA6iF6OCCYd208mpVllKGT7nMnon5Ng/rsUoTi+cH5
	 0aTj1/oTBTdjTwcS84Le+d1hALdaQSsExNv2fKhXpNvzjtb5v9LUvsDEgxTQ0njlpeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9jKBPCC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA17606A320;
	Tue,  1 Dec 2026 15:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9jKBPCC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C7441F00897;
	Tue,  1 Dec 2026 15:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138462;
	bh=majpTt+IcV65Kn3ekh/MFsNmwr21KjrB/iiqft6T8LE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l9jKBPCCM+xHYz1Sf+bU8GaUXc80a8Ua3fVXn5w/EI3yX+wzMvVcxmaPUqA2Q/jWb
	 tl4Zm4eV4gVrlxZs5l1my9oZN5lIHSXuzHUGdzM7flHuc1fSF92hieIA088OXwCfqu
	 6s36szVT2DsZEDbrro0fcPhIUGB+5wvjrvtXrrZPRh7xfNrSu8yX+MWoqxJcRR47wC
	 4lZljNF25c5pYY+iRy73UenBR9zUYKU8oEDq+vzO0YGtdjtSIksSiYTmzMUhfRIrsI
	 2ckEjr0leYdILWzY6qI7Xx8Z8OD/Btsvqx6Da6QziQm/49ihtHi/Uo3aQzpBYMxqDf
	 WH2EQHSLIaW+Q==
Date: Tue, 1 Dec 2026 15:20:47 +0000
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
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1793718940.git.chris@chrisdown.name>

Hi Chris,

Thanks for all this. Sorry for not replying sooner.

I know you have largely done things in reply to my review, but just given my
workload this cycle + us being in firefighting mode ([0]) I think this will have
to wait until next cycle unfortunately.

(My inbox is a disaster zone that I am trying to regain control of...)

[0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/

--
Cheers, Lorenzo
