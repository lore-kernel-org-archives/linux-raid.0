Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583609;
	b=nhza+6Vu/x98ZSYiU1sH2nso+ZJeF6rf6UjKFIiOOnkegLMdbESekGUqVssNFHhNFiO5
	 y+bkPgRCylaR1JSDoUqlJCtK/YzbfbNsNFQ1+/LMKR19GPROS4Ho31WjAHAKmcLeW8ww2
	 0utSSv+iIrh/Qpsq/P0SjZMKXtcIwKuouqzpCgBxPVxeePLLuJ4Cqin1DIe3AA5TqTU06
	 h0mZaBWCNfEz4vktnc1rI14xl+NJHr0xfYwPH9/Hd0g0IOC/i+MB+hGoIBOf7qtZ4ce6e
	 xWD6ejNtmUsZPlzyZV0BZ1NwK/IygBSiPvF9JM41YTKEQwnj+UtDUZI7apRDm6TkGeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=bIkL3j1SUti+mxRknWXsGzjEHfZ++LfAOrCAj6OvBfk=;
	b=vJc8aYKSP2tmJ3oQmDH7lQOY9YiES0jWMrMUWgeBeLTRLqzPWZEAPfDocd5qeZsA46Uk
	 cJ1Vkjnc3Yuy7RITWwkm/Ri2HFPAANNGASTzwJL7TErsoQTnmf//0pZiiX2hYNUablp1o
	 4XaXNXQcMiE+GnJV8P3EQw6O+/+re+jMZ6JgiunS67zPJquGEkwgm/HvG/EEqqr5Wcu7g
	 YPKPepJoPqrkfo8RV0TrupWevLsriRTK5zY6d3+rvJLEXSDrb+tEmprCVbm9JOdtaGo9Y
	 kj273knmNZZzwGVaUYGq2vRCTWKgpQ1alQlrUDCKTOBSrk0bEN+p4jPeG+wNprlYEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIi22bSq;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD0E606A33F
	for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 08:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD0E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIi22bSq
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so4842576eec.1
        for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 00:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797583608; x=1798188408; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bIkL3j1SUti+mxRknWXsGzjEHfZ++LfAOrCAj6OvBfk=;
        b=KIi22bSqmMg/iDLI81bWv8NP0w9FQxMsbXW8YK4pemH7IvC3Fas+Pw/CoQvlZYOFYt
         2YBL0kdO8kBlEw8jtKJBG4+s1D3MiIMXT+MVlD/ksvDfcsZbuZiPb4D7muem9IaN5jai
         Z0cXopGOwFvdrx3AUhzMXBdImkmiCjvwK1f10x1njmrH8HFUNmeoRyKeq5DPHu50sKlO
         sbN89nNZDNu9Qu+YaGAbAXV3pwu94WZM0C73Jc82CTe6TppWoLlkg9DKDzPj8iNxeNe3
         nMHSDydMqJrWEorv2vnAUSNhyoq4HMqj2O6pIZCYAguSEMIhYxxtGBqw5RjlCr008DBY
         OCRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583608; x=1798188408;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bIkL3j1SUti+mxRknWXsGzjEHfZ++LfAOrCAj6OvBfk=;
        b=w8QwA9yKxN+zQLfc35fuNSr8V618AMSwP3gp8sX1NPyDuC8PD+0fJoJyOj+mSh8PUI
         bmdqCy3/fq4yJYZ0JcsxWP9UQ349OJfKcoTYBbik5kW9k62vONCVs8LNA9xoHFBcAMds
         eDwajH0Fp0XSQ4JasJlNC6MyJCBVKkMhflYrFPU2vtQDmxYRhnSz4e3jMN2ITMEGQAGy
         uYspuT6jqjaX4+c94SnQJ4MDaDHkYVQHMLwMn2zPYMK6wr2I/nM5XLmgnSvHQ2zW+yxI
         23/8qR/3LPDInvURJDdDNdB8C575E3IdCxlS7pIKXCjffhYl78ho5a7kYIbS+DWA9tlA
         nQ0A==
X-Gm-Message-State: AB4q+uGdp6M9d36St5lrfg9MrOiRDWGfJqHqRaoD/2Qo/CsrhOGaRI9z
	syxenOEoJNvMdML6eKBpn3ni2XoExstwTcw3PlZXoAFNV2BkWrylQs5x
X-Gm-Gg: AZFdTZeGafN6+oQngSmBn0+n0FJVhfgyRXNrKs6ydBc4+srYqSlUrVENQHl5uxneEfC
	XmS0zgzocD48Mssxh0TRplbw7O/LcHFreSlYLbLShfh/CHYXaUn8tJTvnma4rI6og08RVgu+bh3
	Vn+iligW/0Uv/41JLq+0YSGCfYVeTbtvW6jd8o01Nt/EchNVMCk/MFPXNlI8PvJ6M/87NXxB40D
	Y/Z2f6k/L/3wCRky32CV5IOmNdGbMYsCiycKIb7DMPC33PKnkSysv/yt3iBpMDCAJRDzQCAZFoo
	TfvHmfSVi/ln2aqZbrawOXRacj4gd4aUUQvzPoEEkaGWNR2l0d67ZQbudHie0LoCFyw6w4W234q
	UQRZ/Cc+mSvK8VS40S5EL9daQgZbPzZTQuyqcK+gJx+Swl3WXQobwqZW0s8Chd2Rg86VAUsiosU
	eXGjTqHZnD36o7+yC4f4DIuacsMpBgK070+B5yUFGtvolj/IrrujUa4j34R0u9M5NX89jtVfrko
	4IRFBUZHbi8HY/9WIYMrI4qHmZA+kETxDH0sUsrj+0qQIbc4ZQEJjgjaCyCLHdIGZknugQ3WMCh
	sye/2fuWQH6Iw0KIOtDd+wnaFWii5wLHRyWUxpXm00XyjzdLLS4UOSkhiSH7Ry1D3ZZS+aV7CKF
	cHnoddiU0+VseRwwvCIos/p6CobA9yoIUquHePYBMTkCcFjMSQwNdR6kewEztJVv0mmzZCFm8+8
	+Dzh/GXWGfyz0wCD1FtPP0xU1lptpw5YLQytC2pt4ix1ldDorxxrOhTdCSZXvhMVnP/W+fePBS1
	ZQEgNEgDkf5tvWS2m052mRno2Q=
X-Received: by 2002:a05:7301:5f05:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38a72669091mr6564268eec.31.1797583607987;
        Fri, 18 Dec 2026 00:46:47 -0800 (PST)
Received: from runnervmee2he.xjo3llo3dvgendvvg1x5jcg41a.yx.internal.cloudapp.net ([13.71.236.243])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm20782792eec.18.2026.12.18.00.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:46:47 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: subscribe
Date: Fri, 18 Dec 2026 08:46:46 +0000
Message-ID: <20261218084625.2002-1-ylh440104@gmail.com>
To: netdev+subscribe@vger.kernel.org
Cc: linux-raid@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

subscribe
