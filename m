Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682152;
	b=vy0NsW6fJJpiYmwRemzxFoZsLCnD10LCqFqyuLhy0ENvAk6UXWOlLKOTcpPYtREwmm4h
	 fGdqNFCvJouYPlRUBf7cAspaQ+lwViwHY/MY1O7yoc5ghUclTNO+pZISVPzgPm0p3a7jR
	 x8w1R2x/gjB7/a6z0gfVFjDJIqk2iQZrRQrhGUfGY3I8UEJUSLQ1kQhtObYOvrKGnOoeR
	 xNXZQscBxqCrrF9q4xxBnwL2Tx0VmabgLH7Q4C+iK8OgRWi6+vfYpQZM9PyDDVHcX75NX
	 6IMdp9AUGqENX6sc+s0VWpCSCJ9MxrEFpQBIfpFYJ6FP9za8U9CxJCbKROzWX7Uij0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
	b=rMrS3EB+ufs8i7Nypj33ZGFcnXfMeDuMkUQzY1p1iWLPNWsI7ps/gquN2RVGfDQGkJ2D
	 mmXIrgbCKpE0qdW0Gt7AqkQ0f44ribadnpS/N2RyH1djV9lsShMKp0pq30dJ1XqwRVDsd
	 aNBF9vANYoOFlijxPtxnP/yrEx+FslbsTpLqk4PYHCt+FDoWleKs/gOysPJy0P5kYwcOz
	 j6Ss9M+1aSTS21BbYodI4vZMqc39qMDNp5GPC50sMx/pyXoFMe8kU4DJUbH6KS9Ic5/D7
	 44xUUs56BXzDMpy665g2+v5fq+u63a6KkZA/6grz7qHXf/luCbthR+L0IZxbmzS98Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVtpEDEN;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A31606A69B
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 22:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A31606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVtpEDEN
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492f0a1b685so3280880f8f.0
        for <linux-s390@vger.kernel.org>; Mon, 07 Dec 2026 14:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682150; x=1797286950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=bVtpEDENLB7GacjU6J/qRcwjPB2Yv+CH+///AQe2Y/lq91dIWYTZMmAr4PthY1oBmx
         tZoh0fJoKMy9aRBIJT0C2swwFtCssMewFq64yGj1RL9ZpBpl4Pxy5BcjxXWZLMvMWIbG
         /gisaAN0mBlJ0I/yKeR6Jj0aJ2/6moVRfQ6cvNwElfGkOKVV1Fx+pmryJRs6IwFbYFeJ
         h6cKgAvN/xj0V6/xzsCsXUC7FHlWnY39/FFWigi3R2T4TsA3VuinsQzc5Ks9bw6wYsza
         tbMufrBZdiuGDx9WJyV7yyVHgodKfK4qpJmJLEkuQGOoInHFX+s4a3HDokrhhqr+tgfK
         IUzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682150; x=1797286950;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=pbd8Gnfm0LgBz+VZYgv91KzHbm08cZp35v4ZHHFu7Y7d6VXj2z77qYk0IHrzbIyDHe
         /8XCCR1B/nP0oz+GKoJgERyrywym/ZYpwJ5TVFfOtF+3yaeUiK16l9zaZa2l7lXeoaQ9
         qpEFUxgrVlsBsJXHDGIfFR6QwJUHPth+o6HVRdFQJ553N5S/11PKgxqI55mxyDWcv0c2
         EdqOHKp5DTZCQMY94laM1gUGO4nGjlr+e2XdsRLDzCcUnLfekbq5GvO3pfb/18ufbJUx
         sckfCJsx+dYLf7aVhE0H1WGkxpgLpnE1GTVaajNzy4YIiTDlrbpbf+H2glmWtpjD/jSv
         qhAw==
X-Forwarded-Encrypted: i=1; AL+hErGKB9jjJ21hj804aie3UYJf9kR1SndMwK3qfeN+cXlBJkXeh+mFg1cZd/oh9RKDaPSk5Gs5DEsqnoOK@vger.kernel.org
X-Gm-Message-State: AB4q+uHvDLe6Gddwa35/CtgFoLkTTj7AIohDTsaj4qnESc19xTZVIMOE
	FmBPiokb1ycDIvXrQMZOBvBW4ebCD7WP9lQ/0vE/zPhRzwwELgTcDiHF
X-Gm-Gg: AZFdTZdnkTyYbY++R8G8GvL0S7Ww8uP/4mGpHVlEZMiTtqMWJ08qH6j8CakOKIoqeIx
	fWddtoUCl/d73dFHWwyu7gRMdYtE+/t/yQjw0MY7nfrlT5cNdFvU3fXqgQhy0YKfXA5ImDrJTE9
	x8wiAfHjOK7bmQYDcDG8n/SUMZoB1dT7mRuLzhz401QN6ijWHd3NoMX2FobMvOn52aue8oo9FMr
	rSrrm8Kok6RSvuT51BRdYgWRBi9AoINi1cp6DL2OhIL3vCoeciKP2yWDB/GbpHOIaPte4viqOoN
	8cayQwlBXu1WLvB6X0oV9XgiHfrLsPOjnH5XxMi8+rwSw2qZ4l/x3D3gYALr5dKFsuii1lxJKGS
	rIdRMeA+IOZEPhmGpSHkWU2FjpFidPWRX4qmnVNAYd5+xw0MiEH5cSTdMHY7WhJC/KWFBsiWYpX
	/BDnlKu5pfu1lhRvdibe7YmLEdeb8dX7FLj2O3y5Vv5mpUgjsENWyaOQnEHbr2B/ycVB6JY9sJJ
	NLvBnhdbJozMoGNmoIlZiAIe9I47uAZ428A66GbOZabnTXMluOr69qNmeXczTj8igT/Vh3i9UOT
	aQD4pZYmSznUe8R7V9f4EU2B+JqjwvyQPSY/MP8RnvfnE21TOKvY0Xy3Mh/SIeR6
X-Received: by 2002:a5d:6f18:0:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4d1ec63441amr22736891f8f.49.1796682150328;
        Mon, 07 Dec 2026 14:22:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm25251606f8f.13.2026.12.07.14.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:22:29 -0800 (PST)
Date: Mon, 7 Dec 2026 22:22:27 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, linux-mm@kvack.org, Adrian =?UTF-8?B?QmFybmHFmw==?=
 <abarnas@google.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Andrew
 Morton <akpm@linux-foundation.org>, Andy Lutomirski <luto@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, Brendan Jackman
 <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand
 <david@kernel.org>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Huacai
 Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, Lorenzo
 Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal
 Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley
 <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Russell King
 <linux@armlinux.org.uk>, Suren Baghdasaryan <surenb@google.com>, Thomas
 Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, Vlastimil
 Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261207222227.0c03ae0a@pumpkin>
In-Reply-To: <axbcpoFlFd0Rrliv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	<20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
	<20261203104925.77590A0b-hca@linux.ibm.com>
	<axF9BESVLl_aMnLm@kernel.org>
	<3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
	<axasUJOknSdOWZfc@kernel.org>
	<20261207154905.27838Ecc-hca@linux.ibm.com>
	<axbcpoFlFd0Rrliv@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 7 Dec 2026 18:19:50 +0200
Mike Rapoport <rppt@kernel.org> wrote:

> On Mon, Dec 07, 2026 at 04:49:05PM +0100, Heiko Carstens wrote:
> > On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:  
> > > On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:  
> > > > RISCV names it set_memory_rw_nx() not set_memory_rwnx().  
> > > 
> > > True, but the essence is the same :)
> > > And I like RISCV name better.  
> > 
> > s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
> > would have been named set_memory_ro_x().  
> 
> > But maybe it is only me who sees some inconsisteny here :)  
> 
> It's inconsistent indeed, but unlike rwnx, rox can be pronounced as a
> single syllable :) 

sphynx is a single syllable, rwnx isn't that different.
It also depends on your native language. Never mind Eastern European
languages, Welsh has crwth.

> 
> Do we want to vote? :)

Pink with yellow stripes?

David
