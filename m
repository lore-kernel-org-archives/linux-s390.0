Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921462;
	b=sc3XQigAh/IuSbnqpBJjObnz5ulv06NOmPYv6TF40vcitKetZ9QUDUuJyfWRzmClsQBq
	 UndbGyswTBQ/xJl5g/nXFC+ZK52nOffwBt9iTG9XnrzUA8Ac7SHb0Nz/NGKrNUzO0avV0
	 tt4/DBw8qDW+nqy/7zFawAVmPJiFYhbo24PzuKe0NINYjnM2f4gBqlKCwzfGgKwRBtoFL
	 sUYv20MoplXnkl+ijpHcOdSYaKFIDd6NO5yqmBQNyyqy0l25shQF/85J5jHbZ0bfjuPK9
	 ULmO07KIYJE9006rxOs9xml50z1qP7Quak44HIl3EfEHPmtJtBxAkxm0PrjML1q1F4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921462;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=yW+e175+NCyigudkPX9vR+m3eedaMoAEOjXF5UbTJ88=;
	b=GDXeVgY8QVvyXdNmJiJJ9ORpwYeabL6Xp6Ke1hoa/va4jFUlyzGDe9yTGcYn8qXlMZQR
	 PQ813o/jJXgjIV0YAgwDAU3AnBMYM1DsJ/vBJhnh0rCjIFIeuxzbOxLqphVOFDlAH4scE
	 KGq+GT/uSCpNm+1Fx4mWh0Ozw4O3wXj1KBFK0CQWqToTgYeljC/i6ofdUnEQUNR8LCMU0
	 I+8XkDeV7/X2MA/M+HHvDDkzNnPXVRxNH+imqrruFbjaKIlY29RmtIinBUn+H//VLcQNX
	 xBcl/QAP9s+UIM/hwsIIU6xxnRm2ImnbFJ7x/enLzjyeEm2RWCsWynKiFsGDNRD7C8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fz6nlYDm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C6C606A685;
	Thu, 10 Dec 2026 16:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fz6nlYDm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB211F00A13;
	Thu, 10 Dec 2026 16:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921462;
	bh=yW+e175+NCyigudkPX9vR+m3eedaMoAEOjXF5UbTJ88=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fz6nlYDmezaZ7lKuXNVLznOTy+j2lIQEDpiTtshTygLvKUpvRbntJnfoG053HUzk9
	 WW3BxJZ/bmyf0G4X/y5TmYMp6pFgC+r9nq8OEC2VMMuuAhINwouOxqGdu8KcZlYotU
	 TGJpXPEcXr58eMmf/SBZ+0oTVrbPaeIoQIcHP3t53F5BCu2kPNuch8RXbOJ1naceog
	 GIC1uA9RpJ/+GEeKHrhegt+VjFsPuKuN4MH5c5bb41lAp6YCAV6i3OgEan2pBIDze2
	 O6gJV9oJ6NKSsGz3RHQRuqKy+1M1y5eMoD3XOcXocC2gcALGKrcxOp/cB8RONUpPzk
	 rdH2X3R4rjAqw==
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
Subject: Re: [PATCH v3 19/19] s390/execmem: Select ARCH_HAS_EXECMEM_ROX
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Mike Rapoport <rppt@kernel.org>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
In-Reply-To: <20261207150127.1701117-20-hca@linux.ibm.com>
References: <20261207150127.1701117-1-hca@linux.ibm.com>
 <20261207150127.1701117-20-hca@linux.ibm.com>
Date: Thu, 10 Dec 2026 18:50:48 +0200
Message-Id: <179692144864.4191794.13294049200697541999.b4-review@b4>
X-Mailer: b4 0.16.1-dev

On Mon, 07 Dec 2026 16:01:27 +0100, Heiko Carstens <hca@linux.ibm.com> wrote:
> Select ARCH_HAS_EXECMEM_ROX and use the execmem ROX cache for module
> text, kprobes and ftrace allocations if EDAT1 is available. This allows
> executable memory in the module area to be mapped with large read-only
> pages.
> 
> Add the required execmem_fill_trapping_insns(), which fills memory with
> invalid opcodes.
> 
> [...]

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

-- 
Sincerely yours,
Mike.

