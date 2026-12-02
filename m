Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230105;
	b=1mzw8Jm0y8n5/uVaLdDJ/fIXiNBwwN5G0UfMWpHHO2MkEFfkqYjh9JFY7sCtJMIIh18T
	 f7u6Jru0QK+nOffKmrTIjO7kN8LMO/2PN5afeOx71tggnVDnpRte9WYBDOehIaMwB5It/
	 /Oshq4Ixc2zjCa6AItODqU9vfow7bRXQ/GK+Uewu0/pOZg9i76WOgU38upHn/CZN+fnXE
	 ztueqlVq5UZ8DFsAL7V3/KfTlGW6kyIjxrB+3XF/EmXuwx7UBgHlCcVyXq+9zdj9z7z5r
	 kLbTeDO9pJxlS/OsNVqp9/eW0DUT7TS8z87RIzMZR7wiyBtVDEJzc6wMd5Z6wV5hBOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B86mbH3+wXreL7Sfaa0xqlGOiDTJUTpQ/PJVtQzZ6JM=;
	b=ZsIIwozh//BTno7xJSsa2tN2DacWwx95UrBvhxK/92t1KuXz1kD0/VPcqLkbnFgpC/mf
	 zewWocqtFRYRFLcp0rgh4twPGXzbZiHeqiK+5ODr9Pfysmcv0bJQE8kt1tgBO3K2SsPG+
	 vTgwgWO5rGT9JkXQUeKUkuJxLs5d4OnRX9ZUmn9BGadchlZPrkV03UtFOt/cGQFKH55cQ
	 /qdVhuskNHMonxEQsoSJSV1WgcQ9O2YWnk0Dyl26/jBiewW2eiAAvZszOViFG7iDErPoc
	 z8fpU5S/qdw3xlCtYeVpD2NuxslumM7T8oaxO5vs2+fOwTvcowzz2dDfHhd/x1h7lgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8DG2AwM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD2F606A322
	for <linux-s390@vger.kernel.org>; Wed,  2 Dec 2026 16:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8DG2AwM
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c0ace36e8eso1199658e87.0
        for <linux-s390@vger.kernel.org>; Wed, 02 Dec 2026 08:48:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230103; cv=none;
        d=google.com; s=arc-20260327;
        b=nR+HyRjGYPquMDZW/K++rtv/rE372AARvhRznwxNHl8gT+Y6UWe9AdYrq/qq79Zt/I
         mlqTh13ohx2sJIrCNfUgaH7PKvY77vTUgJXzAbOebpVpB9ZfonG04hRxLZCwZ4jKA3HG
         ZzUWyhYlrYMQl4Ct9VPKZ1on4gPrzHOjRkfO2skCsqkF0QR3a6iblaDR/5HUuEhHg0Qe
         watpnJtEBuQbImO0bRQXdSEtzypZtWY/sCqgWvdvGJgrNoo6N5Tp7Wgci9kSSfd6ZD3A
         dO5vuCnxIsRK8QHDkunF//CyMhWMZXElQ+YITWemim4d9M3XspQyBF0Hb+HOoh3sCKBZ
         pQQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B86mbH3+wXreL7Sfaa0xqlGOiDTJUTpQ/PJVtQzZ6JM=;
        fh=WGtgb5+MgCIa5LmlXoWeLR8tmWxMvJUFwAEIx691EFM=;
        b=APu02NPA0lj7vt3MrpiW7gEnl+uPnB7Ekk5IPh5wcDnS7tgk0lCQyPoNJPg55I/kaq
         NJ7aT59yA91EVBt656GJbMDOMb+WcbHDlRQaspTwQKzVrSI/KbDAIW1SYhpSwO3+cJDC
         vULHZNv95hTx5IC2gxM5NWTqFkhI7/QKjkO4L1Y66wNzNaqlEjgEaBR0MnBVtgppIsMn
         XU8DDyPfy9Pa6/x4AQNLCfuPWN3ism8qGLr9ugkhZYtIQyN3Uq+ZipjRnGpetdoi1/0s
         T6/5lk+yQHwOY28cWkv3dfEc18ig6L/pCm+ByEjoyHmC8QY9FVKQqXK7atlEU3sTre8V
         Iqpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796230103; x=1796834903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B86mbH3+wXreL7Sfaa0xqlGOiDTJUTpQ/PJVtQzZ6JM=;
        b=a8DG2AwMiQ79gFqc81vHbpeyoqlX7DyvNrJV5iJKQLa3UTvBs1dX8mDlxqa6an4WYR
         Ty7NHWMwfaCDWEVsIJAYMWyV9fge0fn7gNC9TGuh4UxiwYEC42Il9BYJBxKnr+Bwlp0I
         qq1qE9FTjTt49VsoNh/w4ayv7RxPapgq5IV9aHlHhuFi2XCHWTGVpzY1VTZgO3LkWRzb
         ooDuR7wadRM1QaJGku6ACn0SC9pdclGHqIxvy0xsoe0OudrMvJSrx7HEG2nEMKDIzaZx
         wd3G9vJkJiYYP9WTkq7vuvrMjRcF7MLGNTIkCVO3K4gM5rND0u0eGdxx8yDFCWol0yto
         ZTaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230103; x=1796834903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B86mbH3+wXreL7Sfaa0xqlGOiDTJUTpQ/PJVtQzZ6JM=;
        b=FMLB8NkstrKCTHORq4w6elYzi/2ka/pJMyZ04jQRh8u/QNfW19msrhSJ1Rx5FDfSnE
         7oKRTP90lCiLQntVIsm8/0xeoFVC0BjGdC8fakTEt0xCN2GlIcHYOneMf+8tNbYgbOtc
         n7P07VRNLpfCmIO2rhFL521hBFtyQRy4/fPPy7TJAWHIkYdcD4OqjPTnW2dkSWuTdTfO
         5fxsm+fOq4xwwNHFpkh/IkLFGE/W9I0KZ7CGPA34WFSwDxibZeBJuRbcPTOywYX59Vf0
         iKWjx9pXT49x1PTdJd2TPlfqLxt+SSHID3zOY0GtL2PX7pbeROtqpFuZzAAhkjKFKMJ4
         1KGg==
X-Forwarded-Encrypted: i=1; AL+hErGEF/rjVuzwwq42+Gb6zSJVYG0WPaAqB/t7WEdfpaH4Epz3ehBwgo5eOFiFYIpNeUUN7cHRBvZZWN5V@vger.kernel.org
X-Gm-Message-State: APuU4Z+67bkGRnVDS1B7khbl/ow4kjOfW+znz9in2T5762HXROb2C4NN
	imoJMgszcAqiWBx9jXcw0hZ698IcCdhZuURJGWIzOOqNwCY3ww58p/hn/BczLmjTGbHLdGe+H8a
	SJLfnJplgFWKU4NsgUi/4QIuoZ+uTc1Q=
X-Gm-Gg: AZFdTZeXGVmwdwDvHR0VkSZUEeOjAS5a8NM4UDQ7dCvW1rOzFJ+nIe6oLJxETfi1RJO
	RsESdob6K+8oLNX3sPooyeyitQT0CufFu/VNhPnePOxD1iDo87rKAY9reiCu68hNrDBuLW6Ou1L
	zNgX9uPZnKxX0g4Mz74LY0Cn+342ifu5g4PPMrdz8bGPFMHocUJy+muVbhS54/5Q3J3pp1BSTgF
	iR27pU4u2B1FaLG7lNF3oEKPo5oCbSHCxzIisi1vkoGJtJzRbFlurqlXDLm7hD2eUPcitmQ7Fo/
	njfiyk4hLvvZBN0HbEVa9YvYWdvBIqSNefbwEM4xYjTrd7+giCpowFbfcUuKb458GC1AVeogklB
	r2gGm+FB9v1B1FRqPRpZ4DPtPFwqIIKMLM58EKXS5gk6GDHUXhhmDwW44gWSiAIOksh1CUSzTlM
	dKDSZ4m+q5TkzL3D5XPDrwPkNqrnStC1q7QoRidr6miCt2SgpjjBHOzTTtnfT6PUciClHrSPz55
	hWhiggbA+2i2Xychxdd+qZ7CMVMX7Rtiwm56GnwjQ9bIt0jV8jPvUAiX1utG/gweh3fz+0AzQ==
X-Received: by 2002:a05:6512:4382:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c1bc75212cmr12471528e87.2.1796230102762; Wed, 02 Dec 2026
 08:48:22 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202163721.2587240-1-japo@linux.ibm.com>
In-Reply-To: <20261202163721.2587240-1-japo@linux.ibm.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 2 Dec 2026 17:48:08 +0100
X-Gm-Features: Aa3M54psWc8DxPNLoo-diKsGMwx5fBdpAQbcqZJGH6RKfZLyxONXsoDEqU_2hg8
Message-ID: <CANiq72mbU5Tkb9BW4W2UNa-aJR+W6R6w2Gj5vbsq_2it0JyVWQ@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] s390/rust: Use -Cforce-frame-pointers instead of -Ctarget-feature=+backchain
To: Jan Polensky <japo@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Miguel Ojeda <ojeda@kernel.org>, linux-s390@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:37=E2=80=AFPM Jan Polensky <japo@linux.ibm.com> wr=
ote:
>
> Newer rustc releases reject -Ctarget-feature=3D+backchain on s390x with
>
>   error: target feature `backchain` cannot be enabled with
>   `-Ctarget-feature`: use `-Cforce-frame-pointers` compiler flag instead
>
> On s390x, -Cforce-frame-pointers now enables the "backchain" LLVM functio=
n
> attribute instead of the generic "frame-pointer" attribute.

But it didn't before, no? So what about older versions?

i.e. should we switch based on the version like we do often with these flag=
s?

Thanks!

Cheers,
Miguel
