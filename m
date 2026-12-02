Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221888;
	b=RvsfHYnm0BhPgbDdtJeXnwIMiJ4t9pfrvSImbI/CoMQjC9vd64uRodvqr5Z2bhCXnvQx
	 BAr76+FJH/cp2GiSPTNFQnt4R9Df5WHiy+/2HN9MmL5wghkibp+7w1WIjxqsbqJek3F7o
	 EksdVEGW24sZGBVUOXiSdKlqtrv4SXB3+K17OoSlPLDdF8TKKuG4arCBUxODe441zo8xm
	 9ALdcK/py9D8uMR2Zb7Y0PWWlxdunAZsEBm+SxFU4kaIlowTTQO4h7EJrtwpEvAUaow57
	 gEWlQVBBf2dDhTN4eqNDmb6s6borZgzT9kHZ0Io9b7cfC/sEXS7DQdxoC0xuoyqfBfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3z9GI4I5SVR/3NPngzXdDm19JnBjim/pEdfzA0+bpsE=;
	b=xIUfiFnNCEpDwA4pDs6sYZsm2KLqqSohu/dlXrJpEfEkqTfrmabgWjR1FKxuWW6UkfLW
	 GqrM1Pf+WYOP5K5GCjjAep51TAlf9izHAnPl3FQje03UxxfZX8vfwCJ82fyjPYMNdm1a/
	 1ftCX1Ix9iA+raxB8eBE2tndRaXoIdMUhhsqWK5r3mA/6RtVe3++eafj5WB5p0NRGC8wB
	 6hMNMRIVvtc+O+17ENzdAVpVegmwYXaH8czfxhAsvCKn80ArEkyarj3O3SVN6oYYTjodM
	 NR8vAyU+Os5kpiWp5AKsSkOUMXnqhyUP8t2TFhyktywV6FrNONaTPntFayLOe6wbH9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=KHYm083k;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F04F606A31A
	for <linux-s390@vger.kernel.org>; Wed,  2 Dec 2026 14:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F04F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=KHYm083k
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c51d158acc6so882250466b.0
        for <linux-s390@vger.kernel.org>; Wed, 02 Dec 2026 06:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796221887; x=1796826687; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3z9GI4I5SVR/3NPngzXdDm19JnBjim/pEdfzA0+bpsE=;
        b=KHYm083kMBdLc9Ds6Fb7cIdnzaFp+emv4CVyhKKXuEkTMhUElSxepaxzGjYQZA7SSa
         SBp7HWJ8JqfXp9x8A9qU2TSMP26aN4KONvy9Uwd79dW9U11RK3pqVBCvmHLUy3P/XUT4
         nFwFTuyX50/DKDri0KZZPcP9JNSNz//2PAwJr4p18/PodUBFcP0GNIWvuPo+Dl8bddsS
         ImppAbKma4xvCtUQpxpbnbzUWNlBBWYdaxukWbX29a1xns0yAf7PsEfeuAGflpu0+wIN
         CK6XkQN6sdFizQ0LoxLCh30yH9lb4tx/FvNZPyHmWsZgo9041U9eYpHexMsgOHo03u3g
         w2Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221887; x=1796826687;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3z9GI4I5SVR/3NPngzXdDm19JnBjim/pEdfzA0+bpsE=;
        b=s23p0aE3E1zSrC1u7puMP8mf9B3Dz2ReGyIYRnD7WpKyHf9Ad6Vzw9mxvJ9losfty2
         WhItccWUbEJYHBhwgIzS0pA7V3pn5qUqwvAxuk/ptiMCXPqyU+XAGGxT6Ub/QbgKJhSL
         XS3yYQdnYfwBAk5BQPu76cMQOSrQ5OvLcAmBW/iSD494h26E4o1jq7uRbgkN1ljFjWZ7
         dFfuxIbYqkRYeGc6sT7wC1rBMoDwma7i9cSb8KGgLYY62w2WZoG0JBPPPukLZkdTFtZv
         5WF1dOmw2Vl7QtcbHvyOffD5FFpOwa9B4EQequ7gYIC7envmo7DF36D3fBV2bv0b+qtz
         L97Q==
X-Forwarded-Encrypted: i=1; AL+hErGqVk5GaxgfiK/jB9EKKIz/H8cPuJcZvoMFP9xDaEHoXwhRnGnEPifVpXFpGP121k2CqsWG1qrxGG+a@vger.kernel.org
X-Gm-Message-State: APuU4Z+9OU17rxezQuXGEL3f2viuexjNXCMRf8gSO4VWi3gDtB9xdclF
	xwUbuvSLRnwQMEEJXn9VeloKk8V25JoyTnVd/0bQ49oj3xEXt9kywpd7ZvFjvKLuBP8=
X-Gm-Gg: AZFdTZfqxrTVqyceqCNfZrw8mVkx2J7oFma0cj232/QS41n0QprEIrGjHmZNmP3vRf9
	LiTz3WxfQLGTPcrKCmZhUC4xxD0JFyEDXMbSTNLXLhiw8j+HMKEQ6lPjrZQ8opsSbZh3nprKozJ
	MP3p9XBtoa5JdQSuY46Kxwg0ME1dGbtFltO/vKkru8kzX32GLYGe+s5oPv6/0XQK5Nmw6kO/KpV
	dfNt4NjQjAUrDeeCgEtMQHTKrua1upK+SI3Be3kmqHMw7lOM3cFGTjSDIHegXTrq1PdfcGWXYjr
	WKQF9D2+faUs2Th+I5U6oappZhPpSpN9Jo7xSDyPhV7yTiMp9X0vN8d6OiscYMo8X4BuRSj79M7
	lSEzq+zGv3jAtqHmqNTx9Bc3xEeeJObPZkNRIniRlSN+ErdLUYlvjxMdaVxSvwfismjXm/Mtf+h
	vM+M1gw+IO/0DBSKT8YyLyCHjDPPWB5uOw5udf5pLbLuwh5cxjbID6nlsjuLukCFk9Yo+spqEYX
	gZcxuYNbJsRTl00Zz2GstqT/rJnnvA+M/Fsuv+6ntnJGhfrzOka5sJ1iGgar7YtS61bHl8Nc2az
	J7A/67NF9VTAxHv29lM=
X-Received: by 2002:a17:906:3b54:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c513a878fe0mr2682192366b.28.1796221886394;
        Wed, 02 Dec 2026 06:31:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm1314323366b.36.2026.12.02.06.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:31:25 -0800 (PST)
Date: Wed, 2 Dec 2026 17:31:22 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>, kvm@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: Re: [PATCH] KVM: s390: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
Message-ID: <axArupiMDjrp5wmW@stanley.mountain>
References: <20261202-reset-v1-1-7a0cd3726655@linux.ibm.com>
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
In-Reply-To: <20261202-reset-v1-1-7a0cd3726655@linux.ibm.com>

On Wed, Dec 02, 2026 at 03:20:02PM +0100, Steffen Eiden wrote:
> This fix is a port from Dan's fix to KVM/arm64. See Link.
> 
> When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
> completes it.  So for a read, the next run increments the PC counter
> and copies data from userspace to the destination vcpu register.
> 
> A reset should cancel the MMIO read/write access.  Otherwise the next
> run will copy memory from userspace to the vcpu and increment the PC
> which skips the first instruction.
> 
> Clear vcpu->mmio_needed in kvm_reset_vcpu()
> 
> Fixes: 0630ce34a00d ("KVM: s390: arm64: Implement vCPU IOCTLs")
> Reported-by: Dan Carpenter <dan@pereq.eu>
> Link: https://lore.kernel.org/all/20261130-double_exception_v3-v3-2-864856664b26@pereq.eu
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
> ---
> @Dan: I copied the commit message word by word and the fix on our side
> is very similar to the one on KVM/arm64. I hope this is OK for you.
> 

Always happy to get a Reported-by tag.  :)

regards,
dan carpenter

