Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668268;
	b=JURSQL58xYv7uM0VIExPbaDDq3cSE5cJMhSI4u/Qos1C3x/TpeFiVCgDpVJeo+XinBQz
	 sfaWtnFQE+WIT8y48RGBO2Q9IFBuHHPCvHms4FJFUDe7BMTJyxKR1ml0KI4pl2YayyxI/
	 66scce+2ete/6WyzTLwKs68p2gegmKTIo+28n7452cEf8rS8tHomIYIsWgLMAAjLdDCTN
	 GsVSUiTQmev0XXje5ePxcHlX0Rgsv2L2zNJXK37CzY6LRc4mI4ermBNz2HRZOuZpUgxJD
	 ixGF61E+1Y2TLLKPi6hOnVsc69eoDSzv0Des5YVZO+SzqDVCyL/BaZPm+N6Z7zgdPOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668268;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3bmiU++mfv8LgThfRXw9OPwlfud4K1j/19s5cp20h3M=;
	b=HPK3dSVOlTBv1GzldaSHdeNUITVDM3tcDYzfmxpMzFaMBN+pGxLQxvu/80myWfXqDHG1
	 DXtCHZ9FjBZZAyALTcHzciD0EJ++VnTdmu/95VOwKzcLnXAHA/1146rh0Ikda9xd8OG/y
	 5cN3lnE9mFxDjgEHTDBfTEFFsSyIkFEqcX/mw6kApn8dXwzG8XG8lr6Lyl/gh+rEUy2Xh
	 /5JQM3IckaJwAfwKUsKiixV9UaEUd5NtqlFbuyo0UMByfyYfxtMermZ/6RmmKLvTZIxIp
	 h8y4pLXHT6abytr/mfn6UhCVuL/5NuvJ0SRDlxvaHldf1aj2lApsLc35DeuY403Dy/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=bsYWO2Fe;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TlxBaMto;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223ED606A32D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 18:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 223ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=bsYWO2Fe;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TlxBaMto
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 50AAE1D002AB
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 13:31:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 07 Dec 2026 13:31:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796668265;
	 x=1796754665; bh=3bmiU++mfv8LgThfRXw9OPwlfud4K1j/19s5cp20h3M=; b=
	bsYWO2Fe2YmjfZk2gJwf0Qr+y4T6jTs48txKAXu/RMTHbjKp7RzirJHlvYK9tyjJ
	pne3uNnQBU6KeGr05k0AClOtuWzn1BxjGOeuPwzysQRpajlCrJAdVIOHaNVyYDkr
	V6QwF1yXOVLYhbU3Ts9BGiexVafXA9SUFPe8EAsIWOJMpji6FxKpGvFiJ1LhWlSe
	FH/1X6ekGR4GrVozOTW2be8iVR/o5pRAZlGHjHHL0Da6dyZW3BgYb0b8oHa65Y1n
	9zAOmyQHqB+/2023zYdfvtckEHbhRW00+S10/Uxsb3C4ipqWxs9Yz6YioylgW9jr
	+42UF6Un/5NN5zMx9JCSYQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796668265; x=
	1796754665; bh=3bmiU++mfv8LgThfRXw9OPwlfud4K1j/19s5cp20h3M=; b=T
	lxBaMtoVJ3wmPG7DYgJqWnCBaB3uzkT5ymmsm+JTVweh4EEignqQ3HwTVa2hhxp6
	npCRcVo+AiIp3sgYBvNXuMz7sOVYZYOzB4gDoz8vWE1keJ/JQ0Dcoq0xXLUbpiaS
	dw7AFEnYfxcxCfV9FPTDgb2sQYUVf8oHqe95tV2MjSJ4xKDnEHqqDk4itNeKPsqg
	R+YWgiifej49fzG/C1I5N/meLIpbF57gmBzo5Eb9GDtQl9LdxQzX7IzTBgUhkPOK
	+J84Y7SuRtD5pB6v+a6xXKtDiDlW6DABNWBJx24GpN1WjeZhPvQijJ3wUXVCzu0N
	QZt88+L7PiwFzLX7pABxw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796668265; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PGxpbnV4LXMzOTBAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:hU3bGVwmSkhOWSiNPfIw1BK/QNdb0Pne8fp/nwMvjbl4RqD
	PWUGzjine/mOv683fST7GPR2Bdo61VEKheE8dyMoZNiEr3xtzqnIHjEcTzrY3Pq1
	GciC5q8P+6AUWEDAQUM4Z5ICykJX2NU8JAMHW4hn61AybHci0m+93mN2EkCQiKX1
	zx+jO132WKeelZAMDZM623sBgiiydkvz4Lv5F58BASJarSZ7MRi6VF26PBiY5IBU
	alkcj3GXQzbD9RXQdvb5iqHOTVFbcghP985/wCV9o1QKQxcSd1462meRUIfeeaxO
	wAkdB8yWGo4asbajU1yyX6O+4a2+y0oYITpGW/A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/79zXVR9+9GtQ4DdocGVApJVjT5xMECryqxFba1i9Zs=:CVWeA/beAAubKKpO92yTczGND1UmYgBzT4z9kpqJHwg=;
X-ME-Sender: <xms:afsWa1z_Imp6BwUqmqpFU5UWArKDLM25qth9plFCgKQP4b_9yVx0lA>
    <xme:afsWaye5W-kOThBGnkuwkrqdjdQt9tPQVDnTO7Obo9hikQGDddE1L47b4EfBKQX1f
    KDpZHrrniCrsUdkYcRUm5VHiX7JuYElJkrqrvnHw4s1N3G0kAQH>
X-ME-Received: <xmr:afsWaz1YEj75zczVs1XbrdtMMdYS5bNcwmh_iNELqDtWKQujSuVMM2ucj6_AlQ>
X-ME-Proxy-Cause: dmFkZTGFFulGdRE2SyyoALiLw+jhAEqeGhc33KnbROu9p1VPL7VB8NpR/cqGQPKSoVYqYj
    QZ6hOFOJbiafLWkQGQvS4in3nIID8eedEs5i3sAzMGJws9Gx2mikwPRVnEn30oOEn4q0Np
    Muy9S7JzZoCRM/sbW6auY4nbgIsacG/nHxaweD20FC0w8/lVSuOoOvOMmkhOYUZAyPAhCF
    JzrZw1WfUj0uJ8VrPlLnRFZ89RYVSQPI9y0Xtnv/x6ongZapjtLNzOhZOLhzINaxKWdBiq
    V+7OkS/26PlbPWeUJrZQuLICyHauHq9alBb0R5T0/z7xMEG7wOD5JwHm6EyPO2nbp2uMm8
    M9uVPUlXcN51q0sHhz+PrHnOQnbJu9qFGKy4YBFgUObqhqRDuCUHq1YhnpGGKltu+NsZer
    bkcuPirtnRpTV0FpY4C6HsCHKITVtUrkKU5aGe9kBBi24SU80HvqXcZvV8tXJq/XbizNuO
    Msm7VFa2CeqxtFmN218DjyLLW++bPaQlys6ZAmwZzRqEUzBeYXCjHuyv5ImQuQnnHS3Yk/
    ws2Sjk0LYj2bRgB0vD7+2bbwadvjZAwPcUwDAvWxVoHPcQ6muQHSWvVQyuO7XzZiRYVq3J
    sirjtVoWSZBvgrSkOZysqSSaUlkNwAjoaIHl3KmX9x9SDTxv1Ni8GukPBdbg
X-ME-Proxy: <xmx:afsWaztnGz2bXev4VmfqjQHZreRTDLvVCMwklpH8zSDVcgFhXcoc-w>
    <xmx:afsWa3_bj16FbrmpFeNRr594mdmHBgyd5vSIcZDCiJESGEk5kr0WoQ>
    <xmx:afsWa_Q1msMnNeQmb7MGip5kF2fUwRi8tWUbyuw1EDGvU4SWMf1CCw>
    <xmx:afsWa1DNDPjhkM4w7nCb8D8hZoaHkVRsMsX5bUJBl9jTa8j2ZJLwxA>
    <xmx:afsWa-HSxlFCP2zJOUp3ijFT_MHWzFWkCtoGmbyIUscgLmYT9fhGUDZQ>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:31:03 -0500 (EST)
Date: Mon, 7 Dec 2026 11:31:01 -0700
From: Alex Williamson <alex@shazbot.org>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Omar Elghoul <oelghoul@linux.ibm.com>, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, hca@linux.ibm.com,
 gor@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com,
 schnelle@linux.ibm.com, mjrosato@linux.ibm.com, alifm@linux.ibm.com,
 farman@linux.ibm.com, gbayer@linux.ibm.com, pasic@linux.ibm.com,
 frankja@linux.ibm.com, imbrenda@linux.ibm.com, alex@shazbot.org
Subject: Re: [PATCH v13 0/5] vfio-pci/zdev: Improved zPCI Function
 Measurement Support
Message-ID: <20261207113101.5fea5af8@shazbot.org>
In-Reply-To: <46664fb9-aa14-4270-ae01-4433943f178d-agordeev@linux.ibm.com>
References: <20261111162758.9792-1-oelghoul@linux.ibm.com>
	<05ba9f68-58b7-4629-9a9b-cb87fcd7eb99-agordeev@linux.ibm.com>
	<b4b317e3-6e77-4729-8c11-2882e9898afd@linux.ibm.com>
	<74f1980f-5e0c-4e3c-bfc2-031844cfd6d7-agordeev@linux.ibm.com>
	<46664fb9-aa14-4270-ae01-4433943f178d-agordeev@linux.ibm.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Mon, 7 Dec 2026 09:53:55 +0100
Alexander Gordeev <agordeev@linux.ibm.com> wrote:

> On Fri, Dec 04, 2026 at 04:22:46PM +0100, Alexander Gordeev wrote:
> > On Fri, Dec 04, 2026 at 09:54:34AM -0500, Omar Elghoul wrote:  
> > > Polite ping, seems like this fell off the radar :) Thanks!  
> > 
> > The series is on the branch below and in -next starting from
> > next-20261119.  
> 
> Hi Alex,
> 
> Are we on track for getting this series upstream via s390 tree?

Yes, you're clear to merge it.  No conflicts currently in my branch and
I have your project branch should anything arise.  Thanks,

Alex
