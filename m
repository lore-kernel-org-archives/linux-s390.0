Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929396;
	b=nLwCArJDqpbzvR+RmSW79Bw4Q8kPurO1BlUsTH8cr2jcxjSDeOhVgCdxbpn60WrvlzUF
	 a4RmF51K2w0GKaaMbD+k/9j5aed6ldBP7ukttX2OT+SP6cDYoG9qM56QfP5pzTiV/ybNv
	 +FlatmhRifPb4JsdNw98HoBGA3x2IudmQ/iYGZUq8/r7sy6hfzWady5N3tpkBEc6r6qN/
	 FVlfGTpcqo59xfX7CamUi4oE5d3vUy9c2noP9fkUejetoaQ2agxdDQc+IDv4z/pPHJ3/Q
	 gEIB3nsIL7kzaazlxOBXvtH8Hehwic4PiadEbPG0VUIAoiZd5oPcQAcy5EvuNG8mcTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
	b=xAEGyCBDp1wyaBLTGwDl5PQ14WZNNJtYvPzfOguIAbF0e6rl37uKIm6TlhnLt/xHN1op
	 DP0zR+B6nJYE+ZQylh7ZZz9DRdJPjuaCySp95UtEMblckEiubx/An8rY8eqwm/s1uOk8I
	 KwSDMcQCkb1n7DC2W9APFqJpGP+/4VEhkRhaVVW0etsUHJgj2QW4MZCp1UaPhF8EyEiQb
	 Z23gBETWctapZmOyeXL755V5orpKroLtB2xUL2uOzClc9P764eipxjPv4PArBQ6kL2rnY
	 JBq9pqug74J0LnAg3HKV0p9OYwdW7+1XOFl4zvC5GMRSZacE9XXzKpIF7YnWKMkUcNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mGWt0Be+;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A99606A32A
	for <linux-s390@vger.kernel.org>; Sun, 29 Nov 2026 05:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A99606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mGWt0Be+
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d07494b0so98806157b3.0
        for <linux-s390@vger.kernel.org>; Sat, 28 Nov 2026 21:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929395; x=1796534195; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=mGWt0Be+ah338qt/qOVZAmCzV4dx2CZtYtMAP0/Uvp1F5hgWzVtZD/24mjrYMKWGMb
         6Sh3zILXEm75LJkwU0pfA2RGfqWCJMe30lW2adRCY6ep/F3K+aeMb0B6FROX/wZoTqMm
         mwLL8ITpuALmwjpmFfwuBRSO85rSb8VEV/quI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929395; x=1796534195;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=H9KuoY0F6cZmptAMHWJuPI4RdjoPUIdSymxx7t32AcIu+VpUoy2nsDByp0KxUotHrR
         BbL/1gYS9VqcN8/YRw/i6zji3kc+mR/WKSjDeD0vfhHdF72bCM4qJd5wCVXH32Vgy3t7
         XCv/pz07Eu7ndWZ96AqRGuzrGTaTVSWSru+oD2AVqHEKAySINCjbbZyJDibFUnccZ2AM
         B/lYWQg9KW4EAo4vOkGGogBPwotSpf69scD3dE9WZ2pPN3L6CbDT5icQnlTwxRf7EEyE
         TH8PvyEm0Go1q4ONIiwPY/MwyJmloQZCMJXRHQa+ZTw9agef9gvfRIlXBMIxF/k7VQyt
         e86g==
X-Forwarded-Encrypted: i=1; AL+hErEjAhFAvLNCmOYwlR0nQoKiQmUhYBFlePSBZSI1qLqD3W1HpHmNiopXadDm3GvrhvAB3WYOpCnUigJC@vger.kernel.org
X-Gm-Message-State: APuU4Z95WRUTTYkeXuquwC+XqgMEPvM8QSy5NmSaFnhbMqmiKWITNH+y
	a1fBRsraxG6+lN/gIgOVnbGKyclspxZZJcTZUl7hsIkgK+kprQJP6zJ9vux+dlM1kKY=
X-Gm-Gg: AZFdTZcotadeW0tL+ktm7EF0WfZo/upt+Dic8LYrxUL35BJhDe1IrGPr85b1vsJ4ebP
	TKJ5I1T9QlBa8turXfHsZGlQKUFP0lZ+lo7gjelzsH2kU4Rh6EK9yGlKYoib1MRlpCh/PKx8V0q
	JaAVSM/MTw3jTWadm264l3ORdBgGS8yvkbhc+NUDSP0toH4Zo9KjZXT3XYfpcpEgP5tLJzLxW0H
	dYWE6T6U7lQ/5ZDvCwWb8TeToqXDYDzV9bMXjNArb5ihx/IBoxebKs+GWhPCgEeHQ3Alp0yNo0f
	t5Yf69orfRHn6doF63u2r4Ck4rQRLsXURg/zf191aI6rd7Oaz8aUwKXAJ+G9c0FF5xhl9uDBL21
	INjKp2Jf+BhAudwIFD43Cwzg9cQm6lL348vgtB8UwScsYTyE0J9pTUbJd4USIUAbosO8REoNQck
	jWAkhRBdkD81nf2W6J2W0N58uQ8Np2bSdI8LAoc1QNgtVY/+/QHepWh15pEEVV97TzpDxUztjgE
	chl71MPnxAIbya/tvk4a82PbJduYmzPzti4O3e9+J0/nvBiwH9tHJaJ9xB4Bvd1zlc8vWmC75ec
	vlZ6T7fQUX3MKp5mtMFYoJKpBqw8P8MtLq5hbm2mvdmBz0lJrUOmNfKIHyM62dCLXVlMy3cLo3B
	xTyF53vHJCRs92DeiLuRDnuGpvv/PUnv+dgPu0szHkCCKbjBOBkJDZP/9v/jzT7QEPaKdvC9uwj
	oDjZvSB4UCOeahXniik1xNHNwxWVU7CI+PC16UENxkOkTb8EzutHFlOmVNi1kVeTSO9PKl51GUp
	djzZ9VvSjvahUin+boZHHI=
X-Received: by 2002:a05:690c:9986:b0:8b4:c8f1:666f with SMTP id 00721157ae682-8b52047a8a1mr106267807b3.17.1795929395170;
        Sat, 28 Nov 2026 21:16:35 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm114089737b3.37.2026.11.28.21.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:16:33 -0800 (PST)
Date: Sat, 28 Nov 2026 21:16:29 -0800
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org,
	Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
	linux-security-module@vger.kernel.org, Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Eric Dumazet <edumazet@kernel.org>, maple-tree@lists.infradead.org,
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Willem de Bruijn <willemb@google.com>, Mina Almasry <almasrymina@google.com>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org, Niklas Schnelle <schnelle@linux.ibm.com>,
	Matthew Rosato <mjrosato@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, iommu@lists.linux.dev,
	linux-s390@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linux-um@lists.infradead.org, cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 00/14] mm/slab: mandate SLAB_MAY_ACCOUNT
	for __GFP_ACCOUNT allocations to avoid wasting memory for slab metadata
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
Message-ID: <awu1LR649K_1PMrJ@chrisdown.name>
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

Hi Harry,

Harry Yoo (Meta) writes:
>While I tried to make sure the sweep is exhaustive, there can be a
>missing conversion. However that is not a correctness problem:
>the objects are just no longer charged to memcgs. Patch 13 adds
>VM_WARN_ON_ONCE in __memcg_slab_post_alloc_hook() to catch such a
>missing conversion.

This series looks good, thank you. But in terms of documentation, I
think we are a little bit light on where the SLAB_MAY_ACCOUNT
requirement is written down. Right now it's only written next to
SLAB_MAY_ACCOUNT in slab.h, but with that it's likely that people
adding __GFP_ACCOUNT won't see it. Could you also perhaps put it in
the __GFP_ACCOUNT comment in gfp_types.h and in
Documentation/core-api/memory-allocation.rst, which both still describe
__GFP_ACCOUNT as enough on its own? The comment above kmem_cache_charge()
also still says that only KMALLOC_NORMAL objects are skipped, so that
could be fixed in patch 14 as well.

I wouldn't block on that, but it would be good to improve this. I've
looked through these and am happy with them, and have tested where
possible so you can add:

Reviewed-by: Chris Down <chris@chrisdown.name>

For patches 1, 13 and 14:

Tested-by: Chris Down <chris@chrisdown.name>

Chris
