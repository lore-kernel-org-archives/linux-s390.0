Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798171515;
	b=5RSxg7bV1KaAlcaFEse97d6Xg5GPZ02zxL3E1ox7EMCdin/wRQDKWPPTCUPmoo4BcmGh
	 3o9IL9B4FcD+Ka8uIm1g8Gz8iQlyBjq6aS8hGd6SZ4NZFY5SKGTM/hpyPMp8bjEQQoOWM
	 iplZ70wYrXH+lZ5vkLzUH4v4eV6CzQsxZXduble5L58rW6Lvrgt8OgtmBRwI9rMjkfscQ
	 zA2c12HKjWC+aZIrwm80EuVmVbfDgAuEtDa3BuVQv0UbMFuYkyjw9oXAG/6UxvQDzRaY1
	 nb356bM/EwVJBJ3hrA0XjuRNydnDrLFOR1CVxC6p5yyqabDp17MM+ZX7UjAxtWAF96w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=lK6Ncx3JyYO53jH+4h2muyB12n+GS7RwYqKBk9lOdtI=;
	b=nL9hmZ2B0/bLkISWhaXEgJHSGz9Uk/SpT20fBCboHujO8cIgNfGBbajotpXu1S0FCbKx
	 erlBDQH8X3P8yAMESR/vt8/RfSk/DEMfPcbhDjPN3qvF3dHQUo8Oexs3kkxYabDnVLK14
	 z4g8+kUZpEd6IGG3odypfm13k18wMfolf85uqImh2cWE1UfZjfmrk1E4i28hliJeX7qN7
	 mfQsB2htoRhBdufIQZ2H5+emFIeNu2RzSxw6Bkb1Amy0KI2dgQ55WAwNsYxognjQkJs6I
	 L+wRD2cSVVShGCLk7lVhg0WKs/aSEYxwdD5DEwH9Pc/q/xsFT7xFQwGa6nJnXrp/bsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7kiTUNN;
	arc=fail smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7718F606A31F
	for <linux-s390@vger.kernel.org>; Fri, 25 Dec 2026 04:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7718F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7kiTUNN
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681d7999c8aso2524005d50.2
        for <linux-s390@vger.kernel.org>; Thu, 24 Dec 2026 20:05:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171514; cv=none;
        d=google.com; s=arc-20260327;
        b=Pe1UanIlTSyFBwMSsNqIZa3oJRK+2nab6SnUUsKDenhsEzv/G4QBUi/JsTSVHuKxnu
         O5/LcyV9HEc5c0hzGm/KSZe1FBu9IhxZBHaHSaXe9O3tcyQZKt92Z8M3bP7JiwPmE+6m
         7gCBEQgjSDi4v9gMuPOSdfV7h+v44a/K9i1Gvqv5/6U41pGdjMQg3bc+Z6zhbGp5o5Bs
         haT7MEzxooW1EiTw3eKRup42J5jvMZjpVEn8LXgaQqB+Lc4mTgttgTt+bPsJwxtz+lz6
         9gdFmNrI4hOQKvCVJleKOhBUugAFqizURBhaBYrVod/ko0TXmphhW2/BIhRfheTZrkQb
         R3XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=lK6Ncx3JyYO53jH+4h2muyB12n+GS7RwYqKBk9lOdtI=;
        fh=oL4zA0owzbUQ+3sLfSaxdJlPXLGN5gXPnr7nP9fJ7wU=;
        b=oLlzMeNSIIXRoqqlpOTXZ4X2IhU9HiM6VBbKlrgkm0iKCpNfr+G3cS8IqnQxCyyQZ1
         xyxrCQNnxoxEF5OwmX59r/Uyl3mxqriD2On2HIfM0UV1ofzADtcj0HjLGgDZpFc0wuV+
         aizsVnJ5jrysIdSUSC/RId/AEahOKpYgX0C5DgPNHi2aHzTxVCQ9+I/cgxQQrVCVXtAE
         Addb1Ac7glpFy6QyxuazRw85rSm7m1TSajTCmUnElbHMMggSHnCmSqugaswS+pmnW/eq
         iw6Fr7z/KCgbxCv/5Zw1Ru+hlBfhNEAfQtpKhvn9ehjANrXm//DqTT2Wh9unGC7gJvqC
         uc7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798171514; x=1798776314; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lK6Ncx3JyYO53jH+4h2muyB12n+GS7RwYqKBk9lOdtI=;
        b=T7kiTUNNK+FIZIZuXPYXAqfMJae5m/OYyLZUEu5j+tVAg6hl93Tkq5Ig5WYeRtI5I2
         p2x/w9Pe12aeuwYCCuubkXFCQMhHod4WPeR/3a8NRxIQ9o3rQ6LgkZkuwfddih2S+w+t
         jOUIRjCEONeNMmQKtTPz/gFkXE+smVIVv1kep72G3R3B9hQa8VAQtc0MztxZ7pOiEbZ3
         q4H4eHFBBN4oFRq03VwrUHJG7aOOP7GMxPdqICBiFTjqGojQRDyxm/3F8WQ0moByVOB0
         cxHRfWOdxXpNZe9cxCjcMkKjj5tH29viAOPxfrfQUUFlM2yMPya2vaqhLkvST4fSYbeJ
         3iJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171514; x=1798776314;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lK6Ncx3JyYO53jH+4h2muyB12n+GS7RwYqKBk9lOdtI=;
        b=AZ/FzeJGAbW+wAKfokDZIl+hHD1Fjb0rVQ24xEB/a28lIEn7XPFoaxbW2ht19G0fA3
         4ag76DprKbC/qmL1vkTBohddtv+QJ8+2EwAnpcYh086DtyCFzXhtopmU0I1+lfiJd1Ax
         e5lhCMtrvvzgi+TkArYbCcMfiXN+NYBKScRGT13BYLPDLWBWlS67k+fWK5dyoo+Mn9DN
         7iY1LS+CIHEV4sOkV+ccxVf4aURSp52tXrbYbn/14V0GL96dOQOiXVkUmKAuCvKxj9eh
         PKH/egiXU+sg7EKQdafJG2VWWYvCUlupm9ysiIVmuU99uUVo84QngNr+R8wTStG06nap
         SivQ==
X-Gm-Message-State: AB4q+uHEq28uXB3ADOtL5iKHqzlPlLWJBGALUuQUqPxZNcCehcGn34tO
	c5vLpThjk9iroNlM2GuJE63LYJ71q5eQFrowdqs6q34ocxpzZJwWF9u/Jcjyk8DzvDhFzaLIasF
	/yNC43aaU/7uRZ8eR4aWSAys07Hd3twA=
X-Gm-Gg: AZFdTZcBeVJznKnh3/iZjKJuQbVxgFjE0waJEbnc5rT/i9TkXq+E+6jbfQ5joxLSnsq
	7jsfSyD7mQwefsdhpiyPOD26xQEXcnMth/SytteSatV50a/RB+v/adRHkcXHXe9R03ZeZrE31Er
	M8K7r61VSyIsU0bhaOz0MMHPawPsOkjQmHonQjYPn7VrcCydIrRFhak//bYWhOtgzDsyKvWGJ8l
	mog74/vhIL2Rd9oHE6OYaE+yIUpcA/q5001MOxbuofJvcaXxkyAy8Ki2WgAmlkjr6fYTm0Gq2SY
	I8pH5snSP50ABz4yjO35kqfRjJDgfr/dpzPJtlgfVOf2zH/4yo27Bbc/KC4urKE6iOFJ56rinXc
	kdJVYjBy5IpzrjErzU/QSIQVe1rijNoRZDAbe2YeFwoGE4QvFz40tHmF1rP0xd2/Cs7EBqoXgul
	AiEMTSniGLLl8yG8h6nLyEAsbHvDO1sMxw7mH+zQ==
X-Received: by 2002:a05:690e:1918:b0:680:5a73:a1a1 with SMTP id
 956f58d0204a3-6820ebc7503mr2276049d50.106.1798171514538; Thu, 24 Dec 2026
 20:05:14 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Suryansh Sijwali <suryanshss1011@gmail.com>
Date: Thu, 24 Dec 2026 23:05:04 -0500
X-Gm-Features: Aa3M54o3fT1WMFq2ZJtlud3SqxdxzuA4_vR5Niynehe13i3yAZAb6fJAK-1DBug
Message-ID: <CADM8ODaO8s0-8v0OV8Re1p_CSTC97f7G9G61FBPi5TaXAE8QkA@mail.gmail.com>
Subject: s390/pkey: does 6.1.y need two more EP11_AES fixes? (sysfs keys since 6.1.53)
To: dengler@linux.ibm.com, freude@linux.ibm.com
Cc: linux-s390@vger.kernel.org, stable@vger.kernel.org, sashal@kernel.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"

Hi,

From reading the code, I think EP11 keys generated through the pkey
sysfs attributes cannot be verified or converted on 6.1.y since
v6.1.53. I have no Crypto Express adapter and have not run this. Could
you confirm?

6.1.y took b9352e4b9b9e ("s390/pkey: fix PKEY_TYPE_EP11_AES handling
for sysfs attributes", f326e37a210e in 6.1), so the attributes now
return PKEY_TYPE_EP11_AES blobs instead of PKEY_TYPE_EP11. It did not
take these two from the same series, which make the driver accept that
type:

  745742dbca11 s390/pkey: fix PKEY_TYPE_EP11_AES handling in
               PKEY_VERIFYKEY2 IOCTL
  d1fdfb0b2f33 s390/pkey: fix PKEY_TYPE_EP11_AES handling in
               PKEY_KBLOB2PROTK[23]

What I see in v6.1.196, drivers/s390/crypto/pkey_api.c:

- pkey_verifykey2() has no branch for TOKVER_EP11_AES_WITH_HEADER and
returns -EINVAL.
- pkey_nonccatok2pkey() skips the header and calls
pkey_ep11key2pkey(), which passes kb->head.len as the key length. For
this type those bytes belong to the session field, so the length is
wrong. The in-kernel callers of pkey_keyblob2pkey() take this path
too.

6.6.y has both fixes. If I read this correctly, either they should go
to 6.1.y as well (they need adapting), or f326e37a210e could be
reverted there. The revert is clean on v6.1.196 and
drivers/s390/crypto builds with it, but I could not test it on
hardware.

I found this by reading the code, while studying stable backports that
miss a prerequisite patch. Claude Opus 5.6 (an AI model) assisted with
the analysis. It has not been confirmed by a test.

If it is a real bug and leads to a fix, I would appreciate being
credited in the commit:

Reported-by: Suryansh Sijwali <suryanshss1011@gmail.com>

Thanks,
Suryansh Sijwali
