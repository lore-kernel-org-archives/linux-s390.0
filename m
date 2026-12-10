Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921460;
	b=Bbfcn0dzcG0WIBv04rdwyFoD4JANAg6yls/jcHTLhTeuy1l7b1DvThQf+IvgGVkkSnct
	 FTK784Y6YGFq5nKVjzrYyQ+xUZjR6At7pVgs94IQKkFfJ/GsJwUV+UNCsJeffhzHAQNNR
	 NJy4HP2asAqhVWtrs66Dx65y4BHlWM6pGueCAw52qxNC18aVjDI/hXFWUJD3vQrpKScrr
	 oyEzc1OJWXjDrx/8hBl/+eY/MuufdhAIGf4c8nLMN/ynZSvg0UGsbQfNO08VsXvEQiNxE
	 /ndOkJn1zCEOC/Ihl4hQLPOqHPw9mO5Tmqotz6B7e8r9QtNa7pjuKxIPaNV//2proSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921460;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=gHze3Q7eWJ5Zh0RE3dLQ1nuwZwYh3aRlZNE12dXAhyE=;
	b=xCs7LVbW8btiMyagx/3CU25wfyV+FJN5RFat1nCXgLoeokb7suhJL97m7PvAxuZVkfqq
	 T5ZVFhI5WdL0+dhaf5WDQ3TZCxrK/OmkJzZJjSYWAXCZQV3TQsbPc9dMgtupTB3ZcRDOw
	 R88aRAnifSGa3Pv9IMjDHb2odaIZx/9Qi+tO9ZG+1+1XQ1mV8A9DkN9gYQ/zI7tMESITe
	 KPAt4cqgZPeWHMmgjmInfl5X38AFbP1veUM6APjKpHDJr58hKj+LC84c4VwM1zd8kRCuR
	 CO5WsANsEmMDTjsNgb3QnCVcgu0uWiba6h6rTq5mhJIzlsu4P9OhomVc5Bp0D3PIMyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTP91Sty;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BEC606A33F;
	Thu, 10 Dec 2026 16:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTP91Sty
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B541D1F0092B;
	Thu, 10 Dec 2026 16:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921459;
	bh=gHze3Q7eWJ5Zh0RE3dLQ1nuwZwYh3aRlZNE12dXAhyE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CTP91StykEhOgw+mptdX23DjdbHgxUbqIYk83hnJgYN3CdlAZMsZTZdIMyY3KaCFM
	 uXkfVVQYYlYvJTok3Bo2xhI+1nPRawe1qhK8KwAqAYNhpvdGm51f9xQHHnh6Po8fxQ
	 o0rufFDew/mHyby2sP0q20M6iNevXXltX46lm3s/kZRmjmRN7QKwwM53onB9wBCQOz
	 WujkmUEv3CJGRDLRX/8yQNMoROuTqGh/t1EhQAIgB53XA3kmYnWHWrAtDDxAWr8Ahj
	 CENooIpdBtBJ9tmILggpWqaumuD3eQzRw2x4twY8M3LC2QAcGN3SUkgBou9/jiDqne
	 aKZ5xyq0DN7rA==
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 18/19] s390/execmem: Add EXECMEM_FTRACE range
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Mike Rapoport <rppt@kernel.org>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
In-Reply-To: <20261207150127.1701117-19-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-19-hca@linux.ibm.com>
Date: Thu, 10 Dec 2026 18:50:48 +0200
Message-Id: <179692144864.4191794.13684210808794148862.b4-review@b4>
X-Mailer: b4 0.16.1-dev

On Mon, 07 Dec 2026 16:01:26 +0100, Heiko Carstens <hca@linux.ibm.com> wrote:
> Add an EXECMEM_FTRACE range with PAGE_KERNEL_ROX protection, so that
> execmem_alloc(EXECMEM_FTRACE, ...) returns ROX memory. This makes the
> explicit set_memory_rox() call for the module ftrace hotpatch
> trampolines obsolete. Remove it.
> 
> All supported machines support EDAT1. For hypervisors which do not
> pass through EDAT1, EXECMEM_ROX_CACHE is disabled, and the direct-map
> alias is left writable for the sake of simplicity.
> 
> [...]

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

-- 
Sincerely yours,
Mike.

