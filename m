Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791445;
	b=AqKPiibYt4i+SpVcG6ddG4OPVQi4xkaQ226N2/FlAfhedq4NYNY1bbP2cKWyLsKhJaKc
	 poNBplwrYSP7V2d9aP8y1zbEdpL46WbRPLu1bVAB7f+lRj2ddxBgRoyyRYE06xBybHN5D
	 uyQUDtuh+xbE60xqUS2Ucxj4V05D545xr7ZF9CMVghTqhIrd+YGjA+urtBKKaOwLcGjR2
	 0QFzqglE1XvWqzZfBh02n9zsYwTotpy6mid01qfNUXw34IjII3pqo02doQWzNRbHirQIg
	 SthTjwHicJx3l2xhO2UoiiSLD3sjHqZmocLmsYscNwZ3u/ZN9X5w4R3LNBPpRD/lCRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
	b=ONBWyoDpHHGAZp1BJTt6b9R2hKpc0VZKFVSqMVxUrGwuu1/oNnoHjMk6g4L+AeC3+2dL
	 CtUvqKZ5XyWIf6UDcBF88fnVmfyuFQx21wdEZNi1uXhBncnvBgpsUNBH16bpdY/HOUUwV
	 5yxuGcO3vID1Wsg1qu+pY/FgBt/cSvG+8VzTVecqmppUpzjibqGayuClyaDbz1Dgd+E58
	 HWhybj2e4/j7D3sE7y4BU3IDFPrfcYz8Xd6yLpx2bMkE6Vi4pFiAfHGIuK9p5qcbDeVKR
	 ZKFf+XKp0Em2gihO7dYW6EI7Ue6xqUsm5hRqZu2675Qz7pRoIeS+F+WFI62nNLMdVWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu2k56JG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB43606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 04:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu2k56JG
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso5154585e9.1
        for <linux-s390@vger.kernel.org>; Tue, 08 Dec 2026 20:44:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791443; cv=none;
        d=google.com; s=arc-20260327;
        b=iA+jpju7Oc/u6xGmO5c93ezMwda1tOaJUwbKvso/eMbhrdf+Rpo7QruwkqOa7ZPGbr
         O1XRUsVLL0b+4gZNu3hXUOxaC7DxmKvO+YeVdv5zLZpPA/nqnTFG027RBUoGUyFW06pL
         HwXHrGhSPdMjKUgPwTGES4bPSaRcRdrzqy0mWkkDB3qRtyWqmjE0uq2rT30M3WiyRShX
         WEwK0EyV5NLpw+QnsRYzRnEo2NfjFRMmCWlBE9C97imOcWFkfEKRK7+TClLSq9N6YeIL
         3RooEbaQhsxkQ+prpwqktyLbk60NoNf2uYLCoEbvFLkpC1bdsUuuP3kd5igkg6zdQ4FF
         36EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        fh=oPvd0IRmLvs3jphMnCt1l8Gpz4WmECmmO9b+xfXS5/M=;
        b=OAq9wmaGuuwNgZYGe8fx9+WTvLvKx9TBEb7WCwTqCct5tfMpqJKm9DM0lrU8/h2ccP
         6j8QgjNKxAWTd1UNB1f0iuupNKnfFyPDMcKiKKNhSDV7qrlEZ587rMcShWwNKtPjbrGd
         KWCk2xDdlu4+ZnQDmLrGT2HZTeItvgR42qvIG43j2nnO9uumvoOXHynaVrt3u6lz6kSF
         X4sCkwf6tKUYqqrJ4eCcEFFp1Xq4VodmeK60+Yh5wMcxiZhXNcDcPXElFqTRkNZgucnj
         kaCbpxKaAbFrGW0t/cS4gsA/KnrH9znpZhMUYoe5vu0EKU8p26qhszJxqFf3JFmyfyDi
         wtng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791443; x=1797396243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        b=yu2k56JGhf14ILfYY8fnZpucNFBIpAJOV98W3rKUcMDxjyHHuygtiyfuuIzBvmlL9e
         hQiWtt/ZnW8Wv/vY02u4NRLcwsR+zHusfIvJOEvUIs5vsnYb+Bi1vc70OzYmgYzX86IB
         AHFqO94jKM5MoQ44YLuDj+gz36Mo7hGMuxLf0l4NQrC7AYBfiOOk4bcGI/qB3PFHl7aj
         U7a9Fq96kNKd7Iu9DMd6viHGSIz8h9kGW8alRCQMFSrwP9Vz9IOJVKSJxa+WoRbjgfxn
         mZPvX1yyvduayBPihezhVrgyvhd+0O9tqnBRxme7miRNqGwqvNjHzo0n4JfgDImcXklt
         cCHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791443; x=1797396243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        b=m7TlBIGMu3TfcaOkBUwacErBT/AOo7eCP813+i6j2eW0On2IIejZ8lsdKueRF+PZDe
         oDwTVanYWySTqvi8Lt3bsWX4Jk4CVhBaxcDWpZgIlp7f7E5dq3vm05G4B6rI1tPNKaLn
         uIKcUD+xhs9N/v0A6j170XTpg5RoeEpSPl2Stcjwprk4L/SA5Y3YzlLDavoTbemZM7HJ
         UDSefS/IDk5LctYybYtVv6LiU1zOeGMdSwAxYDVEbmDjnO25XOZtjwghXQKgpR9UQSFY
         K8Wz4uZTcWr57nZkDJ3f21wtYa4p/k567AKliPiykmFShJvAmlHG2oOw/QpiaJALmdpt
         fYeQ==
X-Forwarded-Encrypted: i=1; AL+hErGXwaAkRxdQNGVh2sJCHFuxxaB9SA9cZ3UKoQ4mNz27EgGTFvoAK4ryVVq1eZFepYsymyj9AlaSZdY+@vger.kernel.org
X-Gm-Message-State: APuU4Z88/1vmYvHV+cAFxqS5ISKzQxBCTDE9m2RMVgw5CZe+wmpd4vjf
	QqhhZ3t4b3ueyc6qN0/btEaLvPnXkbgplWNo6aFRSITYICsfX7JZ6A0y1+THXUecRBbSJiUG726
	RwsghIexR03lQFs2o7P7tizPrXo/CJf4=
X-Gm-Gg: AZFdTZeKyoN7MtgHzMKsg5M28tUR+1SqQ25BPGGaorabeVULbUsH2iqCeDtYEMCOAcA
	tV29silDKY5nPoa47TNNGqaB2DI04M6awIQM2BVhOa3aF9aLvghZ+grr8954n5fDvCPUJ8daade
	8eIN3Lijdi1g/4/hI09VfVwcKwD85K0dDMkk7iXAK5OQVM2Y6IHWr/zrWVwY5IYHSlh3Jdrq3OJ
	TmXle6UVj/kTrpHYhge9zRTv2R603fTcB+IEtwzwWU89iyQ43kOY+fV09zbnRITfIw8R/j8/Nic
	zXfAUo+eeb+G0SUOYUzndgvK0+pK5xvyGwjGNo2Y0qIzu7Z0D10mEDoQlDC5LoDc20gZITvzybG
	is+djUYEFIY0ND1za3u8JuhbCP4gmhSAujP9W/Jjns8zKDXCIm3vICd2V+MSJZlZrcS/pH7hJFJ
	18sYQLI/mZnUJCftA=
X-Received: by 2002:a05:600c:6744:b0:4bb:6118:4c9a with SMTP id
 5b1f17b1804b1-4bc0ed519eemr30445855e9.30.1796791443173; Tue, 08 Dec 2026
 20:44:03 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-smc-mr-v2-1-84586876eece@gmail.com> <axdfpWyD42Yokxxp@linux.alibaba.com>
In-Reply-To: <axdfpWyD42Yokxxp@linux.alibaba.com>
From: Wong Steve <shyckless@gmail.com>
Date: Wed, 9 Dec 2026 12:43:50 +0800
X-Gm-Features: Aa3M54rJ0HG_CG6zAYwr_lSPPLe76CF2_u3LpZSAl3rFWPDynfU-2znJaB_XUk4
Message-ID: <CA+X8SdhL3kjYtv0DBva8rhdp7qS5D-f4mVxg8n8BHHfgqoG==w@mail.gmail.com>
Subject: Re: [PATCH net v2] net/smc: deregister the MR when SG mapping fails
To: dust.li@linux.alibaba.com
Cc: alibuda@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com, 
	pabeni@redhat.com, linux-s390@vger.kernel.org, tonylu@linux.alibaba.com, 
	kuba@kernel.org, vulab@iscas.ac.cn, willemb@google.com, horms@kernel.org, 
	edumazet@kernel.org, netdev@vger.kernel.org, guwen@linux.alibaba.com, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026, Dust Li wrote:
  > I took another look at this. Since SMC requires full mapping rather
  > than partial mapping, I think smc_ib_map_mr_sg() should clean up /
  > unmap on partial success, similar to smc_ib_buf_map_sg() [1].

  Thanks for looking again. ib_map_mr_sg() has no unmap counterpart, so
  a partial MR mapping leaves nothing behind by itself. The resource that
  leaks is the MR from ib_alloc_mr() in smc_ib_get_memory_region().

  How about this for v3: smc_ib_map_mr_sg() checks for a full mapping
  itself and returns 0 or -EINVAL, like smc_ib_buf_map_sg() after
  Mahanta's patch, and smc_ib_get_memory_region() deregisters the MR it
  allocated when that fails. Would that work for you?

  Thanks,
  Suyuan

Dust Li <dust.li@linux.alibaba.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=888=E6=
=97=A5=E5=91=A8=E4=BA=8C 09:38=E5=86=99=E9=81=93=EF=BC=9A
>
> On 2026-12-07 15:35:27, Suyuan Wang via B4 Relay wrote:
> >From: Wentao Liang <vulab@iscas.ac.cn>
> >
> >When smc_ib_map_mr_sg() maps fewer entries than the SG table holds,
> >smc_ib_get_memory_region() returns -EINVAL with the memory region
> >still allocated and its pointer left in buf_slot->mr[link_idx].
> >The caller only undoes the DMA mapping and frees the SG table, and
> >because buf_desc->is_map_ib[] is set only after this function
> >succeeds, smcr_buf_unmap_link() later skips the buffer.  Both the
> >MR and the pd->usecnt reference taken by ib_alloc_mr() are lost.
> >
> >The stale pointer is also harmful: a retry takes the "already done"
> >shortcut and treats a memory region that was never mapped as valid.
> >
> >Deregister the memory region and clear the slot before returning.
> >
> >Found by code inspection. It has not been seen triggered.
> >
> >Fixes: 897e1c245773 ("net/smc: use separate memory regions for RMBs")
> >Cc: stable@vger.kernel.org
> >Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
> >Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
> >Reviewed-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> >Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> >---
> >v2 is Wentao's patch from November, resent with the review comments
> >addressed, since no new version came:
> >- Add the "net" tree to the subject prefix (Mahanta).
> >- Drop the malformed Assisted-by line (Dust, Mahanta).
> >- Say how the issue was found (netdev bot).
> >- Add the Reviewed-by tags given on v1.
> >
> >I found the same leak independently and checked the fix. Compile
> >tested on x86_64 (W=3D1, no new warnings).
> >
> >v1: https://lore.kernel.org/netdev/20261104022812.1484233-1-vulab@iscas.=
ac.cn/
> >---
> > net/smc/smc_ib.c | 5 ++++-
> > 1 file changed, 4 insertions(+), 1 deletion(-)
> >
> >diff --git a/net/smc/smc_ib.c b/net/smc/smc_ib.c
> >index daaa8a72da90..fa21d269196e 100644
> >--- a/net/smc/smc_ib.c
> >+++ b/net/smc/smc_ib.c
> >@@ -735,8 +735,11 @@ int smc_ib_get_memory_region(struct ib_pd *pd, int =
access_flags,
> >       }
> >
> >       if (smc_ib_map_mr_sg(buf_slot, link_idx) !=3D
> >-                           buf_slot->sgt[link_idx].orig_nents)
> >+                           buf_slot->sgt[link_idx].orig_nents) {
> >+              smc_ib_put_memory_region(buf_slot->mr[link_idx]);
> >+              buf_slot->mr[link_idx] =3D NULL;
>
> I took another look at this. Since SMC requires full mapping rather
> than partial mapping, I think smc_ib_map_mr_sg() should clean up /
> unmap on partial success, similar to smc_ib_buf_map_sg() [1].
>
> [1] https://lore.kernel.org/netdev/20261204055639.228261-1-mjambigi@linux=
.ibm.com
>
> Best regards,
> Dust
>
